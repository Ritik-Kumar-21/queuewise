import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/queue_helpers.dart';

/// Endpoint for scheduling campus department appointments and checking into
/// live queues when arriving for an appointment slot.
class AppointmentEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const int _slotDurationMinutes = 30;
  static const int _slotCapacity = 3;
  static const int _startHour = 9;
  static const int _endHour = 17;

  /// Returns available 30-minute appointment slots for [departmentId] on [date].
  Future<List<AppointmentSlot>> getAvailableSlots(
    Session session,
    int departmentId,
    DateTime date,
  ) async {
    final dept = await Department.db.findById(session, departmentId);
    if (dept == null || !dept.isActive) {
      throw QueueException(
        message: 'Department not found or inactive.',
        code: 'department_inactive',
      );
    }

    final localDate = date.toLocal();
    final dayStart = DateTime(
      localDate.year,
      localDate.month,
      localDate.day,
      _startHour,
    );
    final dayEnd = DateTime(
      localDate.year,
      localDate.month,
      localDate.day,
      _endHour,
    );

    final existing = await Appointment.db.find(
      session,
      where: (t) =>
          t.departmentId.equals(departmentId) &
          (t.slotStart >= dayStart.toUtc()) &
          (t.slotStart < dayEnd.toUtc()) &
          t.status.notEquals(AppointmentStatus.cancelled),
    );

    final now = DateTime.now();
    final slots = <AppointmentSlot>[];
    var cursor = dayStart;
    while (cursor.isBefore(dayEnd)) {
      final slotEnd = cursor.add(const Duration(minutes: _slotDurationMinutes));
      final cursorUtc = cursor.toUtc();
      final bookedCount = existing
          .where((a) => a.slotStart.toUtc() == cursorUtc)
          .length;
      final isFuture = slotEnd.isAfter(now);
      slots.add(
        AppointmentSlot(
          slotStart: cursorUtc,
          slotEnd: slotEnd.toUtc(),
          bookedCount: bookedCount,
          capacity: _slotCapacity,
          isAvailable: isFuture && bookedCount < _slotCapacity,
        ),
      );
      cursor = slotEnd;
    }

    return slots;
  }

  /// Books a 30-minute appointment slot at [departmentId].
  Future<AppointmentView> bookAppointment(
    Session session, {
    required int departmentId,
    required DateTime slotStart,
    required String purpose,
  }) async {
    final user = await requireCampusUser(session);
    final cleanPurpose = purpose.trim();
    if (cleanPurpose.isEmpty) {
      throw QueueException(
        message: 'Please provide a brief purpose for your appointment.',
        code: 'invalid_purpose',
      );
    }

    final slotStartUtc = slotStart.toUtc();
    final slotEndUtc = slotStartUtc.add(
      const Duration(minutes: _slotDurationMinutes),
    );
    if (slotEndUtc.isBefore(DateTime.now().toUtc())) {
      throw QueueException(
        message: 'Cannot book an appointment slot that has already ended.',
        code: 'past_slot',
      );
    }

    final dept = await Department.db.findById(session, departmentId);
    if (dept == null || !dept.isActive) {
      throw QueueException(
        message: 'Department not found or inactive.',
        code: 'department_inactive',
      );
    }

    final created = await session.db.transaction((tx) async {
      final existingInSlot = await Appointment.db.find(
        session,
        where: (t) =>
            t.departmentId.equals(departmentId) &
            t.slotStart.equals(slotStartUtc) &
            t.status.notEquals(AppointmentStatus.cancelled),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );

      if (existingInSlot.length >= _slotCapacity) {
        throw QueueException(
          message: 'This time slot is full. Please choose another slot.',
          code: 'slot_full',
        );
      }

      final duplicate = existingInSlot.any(
        (a) => a.studentAuthUserId == user.authUserId,
      );
      if (duplicate) {
        throw QueueException(
          message: 'You already have a booking in this time slot.',
          code: 'duplicate_appointment',
        );
      }

      final codeSuffix = 100 + Random().nextInt(900);
      final bookingCode = 'APT-${dept.code}$codeSuffix';

      return Appointment.db.insertRow(
        session,
        Appointment(
          bookingCode: bookingCode,
          departmentId: departmentId,
          studentAuthUserId: user.authUserId,
          studentName: user.fullName,
          studentCampusId: user.campusId,
          slotStart: slotStartUtc,
          slotEnd: slotEndUtc,
          purpose: cleanPurpose,
        ),
        transaction: tx,
      );
    });

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.appointmentBooked,
      departmentId: departmentId,
      message: 'Appointment ${created.bookingCode} booked for ${dept.name}.',
    );

    return AppointmentView(
      appointment: created,
      departmentName: dept.name,
      departmentCode: dept.code,
      departmentLocation: dept.location,
    );
  }

  /// Returns all appointments belonging to the signed-in user.
  Future<List<AppointmentView>> getMyAppointments(Session session) async {
    final user = await requireCampusUser(session);
    final rows = await Appointment.db.find(
      session,
      where: (t) => t.studentAuthUserId.equals(user.authUserId),
      orderBy: (t) => t.slotStart.desc(),
      limit: 50,
    );
    return _hydrateViews(session, rows);
  }

  /// Cancels a scheduled appointment owned by the signed-in user.
  Future<Appointment> cancelAppointment(
    Session session,
    int appointmentId,
  ) async {
    final user = await requireCampusUser(session);
    final apt = await Appointment.db.findById(session, appointmentId);
    if (apt == null) {
      throw QueueException(
        message: 'Appointment not found.',
        code: 'appointment_not_found',
      );
    }
    if (apt.studentAuthUserId != user.authUserId) {
      throw QueueException(
        message: 'Only the booking owner can cancel this appointment.',
        code: 'forbidden_appointment',
      );
    }
    if (apt.status != AppointmentStatus.scheduled) {
      throw QueueException(
        message: 'Only scheduled appointments can be cancelled.',
        code: 'invalid_status',
      );
    }

    final updated = await Appointment.db.updateRow(
      session,
      apt.copyWith(status: AppointmentStatus.cancelled),
    );

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.appointmentUpdated,
      departmentId: updated.departmentId,
      message: 'Appointment ${updated.bookingCode} cancelled.',
    );

    return updated;
  }

  /// Checks into a scheduled appointment by issuing a live queue token.
  Future<TicketPositionInfo> checkInAppointment(
    Session session,
    int appointmentId,
  ) async {
    final user = await requireCampusUser(session);
    final apt = await Appointment.db.findById(session, appointmentId);
    if (apt == null) {
      throw QueueException(
        message: 'Appointment not found.',
        code: 'appointment_not_found',
      );
    }
    if (apt.studentAuthUserId != user.authUserId) {
      throw QueueException(
        message: 'Only the booking owner can check in.',
        code: 'forbidden_appointment',
      );
    }
    if (apt.status != AppointmentStatus.scheduled) {
      throw QueueException(
        message: 'This appointment has already been checked in or closed.',
        code: 'invalid_status',
      );
    }

    final ticket = await createQueueTicketAtomic(
      session,
      user: user,
      departmentId: apt.departmentId,
      notes: 'Appointment ${apt.bookingCode}: ${apt.purpose}',
    );

    await Appointment.db.updateRow(
      session,
      apt.copyWith(
        status: AppointmentStatus.checkedIn,
        ticketId: ticket.id,
      ),
    );

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.appointmentUpdated,
      departmentId: apt.departmentId,
      ticketId: ticket.id,
      ticketNumber: ticket.ticketNumber,
      message:
          'Appointment ${apt.bookingCode} checked in as ${ticket.ticketNumber}.',
    );

    return buildTicketPositionInfo(session, ticket);
  }

  /// Staff/admin endpoint to inspect appointments for [departmentId].
  Future<List<AppointmentView>> getDepartmentAppointments(
    Session session,
    int departmentId,
  ) async {
    await requireStaffOrAdmin(session, departmentId: departmentId);
    final rows = await Appointment.db.find(
      session,
      where: (t) =>
          t.departmentId.equals(departmentId) &
          t.status.notEquals(AppointmentStatus.cancelled),
      orderBy: (t) => t.slotStart,
      limit: 50,
    );
    return _hydrateViews(session, rows);
  }

  Future<List<AppointmentView>> _hydrateViews(
    Session session,
    List<Appointment> rows,
  ) async {
    if (rows.isEmpty) return [];
    final deptIds = rows.map((r) => r.departmentId).toSet();
    final depts = await Department.db.find(
      session,
      where: (t) => t.id.inSet(deptIds),
    );
    final deptMap = <int, Department>{
      for (final d in depts) d.id!: d,
    };

    return rows.map((apt) {
      final dept = deptMap[apt.departmentId];
      return AppointmentView(
        appointment: apt,
        departmentName: dept?.name ?? 'Department',
        departmentCode: dept?.code ?? '-',
        departmentLocation: dept?.location ?? '',
      );
    }).toList();
  }
}
