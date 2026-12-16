import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/queue_helpers.dart';

/// Staff-facing endpoint for managing department queues, calling tokens,
/// verifying QR passes, and controlling queue availability.
class StaffEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns all departments the signed-in staff member or admin can manage.
  Future<List<Department>> getManagedDepartments(Session session) async {
    final user = await requireStaffOrAdmin(session);
    final scopes = session.authenticated?.scopes ?? <Scope>{};
    final isAdmin = user.role == UserRole.admin || scopes.contains(Scope.admin);

    if (isAdmin) {
      return Department.db.find(
        session,
        where: (t) => t.isActive.equals(true),
        orderBy: (t) => t.id,
      );
    }

    final profiles = await StaffProfile.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(user.authUserId) & t.isActive.equals(true),
    );
    final deptIds = <int>{
      for (final p in profiles) p.departmentId,
      if (user.assignedDepartmentId != null) user.assignedDepartmentId!,
    };
    if (deptIds.isEmpty) {
      return [];
    }

    return Department.db.find(
      session,
      where: (t) => t.id.inSet(deptIds) & t.isActive.equals(true),
      orderBy: (t) => t.id,
    );
  }

  /// Loads the live staff queue dashboard for [departmentId].
  Future<StaffDashboardData> getDashboard(
    Session session,
    int departmentId,
  ) async {
    await requireStaffOrAdmin(session, departmentId: departmentId);

    final dept = await Department.db.findById(session, departmentId);
    if (dept == null) {
      throw QueueException(
        message: 'Department not found.',
        code: 'department_not_found',
      );
    }

    final settings = await QueueSettings.db.findFirstRow(
      session,
      where: (t) => t.departmentId.equals(departmentId),
    );

    QueueTicket? serving;
    if (dept.currentServingTicketId != null) {
      serving = await QueueTicket.db.findById(
        session,
        dept.currentServingTicketId!,
      );
      if (serving != null && serving.status != TicketStatus.serving) {
        serving = null;
      }
    }

    final calledTickets = await QueueTicket.db.find(
      session,
      where: (t) =>
          t.departmentId.equals(departmentId) &
          t.status.equals(TicketStatus.called),
      orderBy: (t) => t.sequenceNumber,
    );

    final waitingTickets = await QueueTicket.db.find(
      session,
      where: (t) =>
          t.departmentId.equals(departmentId) &
          t.status.equals(TicketStatus.waiting),
      orderBy: (t) => t.sequenceNumber,
    );

    final todayStart = startOfTodayUtc();
    final completedToday = await QueueTicket.db.find(
      session,
      where: (t) =>
          t.departmentId.equals(departmentId) &
          t.status.equals(TicketStatus.completed) &
          (t.createdAt >= todayStart),
    );

    final skippedTodayCount = await QueueTicket.db.count(
      session,
      where: (t) =>
          t.departmentId.equals(departmentId) &
          t.status.equals(TicketStatus.skipped) &
          (t.createdAt >= todayStart),
    );

    double avgWaitMinutes = 0;
    final waitDurations = <double>[];
    for (final t in completedToday) {
      final endTime = t.servingStartedAt ?? t.calledAt;
      if (endTime != null) {
        final mins = endTime.difference(t.createdAt).inSeconds / 60.0;
        if (mins >= 0) {
          waitDurations.add(mins);
        }
      }
    }
    if (waitDurations.isNotEmpty) {
      avgWaitMinutes =
          waitDurations.reduce((a, b) => a + b) / waitDurations.length;
    }

    return StaffDashboardData(
      department: dept,
      settings: settings,
      currentlyServing: serving,
      calledTickets: calledTickets,
      waitingTickets: waitingTickets,
      completedTodayCount: completedToday.length,
      skippedTodayCount: skippedTodayCount,
      avgWaitMinutesToday: avgWaitMinutes,
    );
  }

  /// Calls the next waiting ticket in [departmentId].
  Future<QueueTicket?> callNext(Session session, int departmentId) async {
    await requireStaffOrAdmin(session, departmentId: departmentId);

    final calledTicket = await session.db.transaction((tx) async {
      final deptRows = await Department.db.find(
        session,
        where: (t) => t.id.equals(departmentId),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      final dept = deptRows.firstOrNull;
      if (dept == null) {
        throw QueueException(
          message: 'Department not found.',
          code: 'department_not_found',
        );
      }

      final nextWaiting = await QueueTicket.db.findFirstRow(
        session,
        where: (t) =>
            t.departmentId.equals(departmentId) &
            t.status.equals(TicketStatus.waiting),
        orderBy: (t) => t.sequenceNumber,
        transaction: tx,
      );

      if (nextWaiting == null) {
        return null;
      }

      return QueueTicket.db.updateRow(
        session,
        nextWaiting.copyWith(
          status: TicketStatus.called,
          calledAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
    });

    if (calledTicket != null) {
      await broadcastQueueEvent(
        session,
        eventType: QueueEventType.ticketCalled,
        departmentId: departmentId,
        ticketId: calledTicket.id,
        ticketNumber: calledTicket.ticketNumber,
        message: 'Now calling token ${calledTicket.ticketNumber}!',
      );
    }

    return calledTicket;
  }

  /// Transitions a waiting or called ticket to `serving`.
  Future<QueueTicket> markServing(Session session, int ticketId) async {
    final ticket = await QueueTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw QueueException(
        message: 'Ticket not found.',
        code: 'ticket_not_found',
      );
    }
    await requireStaffOrAdmin(session, departmentId: ticket.departmentId);

    if (ticket.status != TicketStatus.called &&
        ticket.status != TicketStatus.waiting) {
      throw QueueException(
        message: 'Only waiting or called tickets can be marked as serving.',
        code: 'invalid_status',
      );
    }

    final updated = await session.db.transaction((tx) async {
      final dept = await Department.db.findById(
        session,
        ticket.departmentId,
        transaction: tx,
      );
      if (dept == null) {
        throw QueueException(
          message: 'Department not found.',
          code: 'department_not_found',
        );
      }

      // If another ticket was serving in this department, mark it completed.
      if (dept.currentServingTicketId != null &&
          dept.currentServingTicketId != ticket.id) {
        final previous = await QueueTicket.db.findById(
          session,
          dept.currentServingTicketId!,
          transaction: tx,
        );
        if (previous != null && previous.status == TicketStatus.serving) {
          await QueueTicket.db.updateRow(
            session,
            previous.copyWith(
              status: TicketStatus.completed,
              completedAt: DateTime.now().toUtc(),
            ),
            transaction: tx,
          );
        }
      }

      final now = DateTime.now().toUtc();
      final servingTicket = await QueueTicket.db.updateRow(
        session,
        ticket.copyWith(
          status: TicketStatus.serving,
          calledAt: ticket.calledAt ?? now,
          servingStartedAt: now,
        ),
        transaction: tx,
      );

      await Department.db.updateRow(
        session,
        dept.copyWith(currentServingTicketId: servingTicket.id),
        transaction: tx,
      );

      return servingTicket;
    });

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.ticketServing,
      departmentId: updated.departmentId,
      ticketId: updated.id,
      ticketNumber: updated.ticketNumber,
      message: 'Now serving token ${updated.ticketNumber}.',
    );

    return updated;
  }

  /// Marks a ticket as completed and clears the department's serving pointer.
  Future<QueueTicket> completeTicket(Session session, int ticketId) async {
    final ticket = await QueueTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw QueueException(
        message: 'Ticket not found.',
        code: 'ticket_not_found',
      );
    }
    await requireStaffOrAdmin(session, departmentId: ticket.departmentId);

    if (ticket.status == TicketStatus.completed ||
        ticket.status == TicketStatus.cancelled) {
      throw QueueException(
        message: 'Ticket is already finalized.',
        code: 'invalid_status',
      );
    }

    final updated = await session.db.transaction((tx) async {
      final now = DateTime.now().toUtc();
      final completed = await QueueTicket.db.updateRow(
        session,
        ticket.copyWith(
          status: TicketStatus.completed,
          servingStartedAt: ticket.servingStartedAt ?? now,
          completedAt: now,
        ),
        transaction: tx,
      );

      final dept = await Department.db.findById(
        session,
        ticket.departmentId,
        transaction: tx,
      );
      if (dept != null && dept.currentServingTicketId == ticket.id) {
        await Department.db.updateRow(
          session,
          dept.copyWith(currentServingTicketId: null),
          transaction: tx,
        );
      }

      return completed;
    });

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.ticketCompleted,
      departmentId: updated.departmentId,
      ticketId: updated.id,
      ticketNumber: updated.ticketNumber,
      message: 'Token ${updated.ticketNumber} has been completed.',
    );

    return updated;
  }

  /// Marks a waiting, called, or serving ticket as skipped.
  Future<QueueTicket> skipTicket(Session session, int ticketId) async {
    final ticket = await QueueTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw QueueException(
        message: 'Ticket not found.',
        code: 'ticket_not_found',
      );
    }
    await requireStaffOrAdmin(session, departmentId: ticket.departmentId);

    if (ticket.status == TicketStatus.completed ||
        ticket.status == TicketStatus.cancelled ||
        ticket.status == TicketStatus.skipped) {
      throw QueueException(
        message: 'Ticket cannot be skipped in its current state.',
        code: 'invalid_status',
      );
    }

    final updated = await session.db.transaction((tx) async {
      final skipped = await QueueTicket.db.updateRow(
        session,
        ticket.copyWith(
          status: TicketStatus.skipped,
          completedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      final dept = await Department.db.findById(
        session,
        ticket.departmentId,
        transaction: tx,
      );
      if (dept != null && dept.currentServingTicketId == ticket.id) {
        await Department.db.updateRow(
          session,
          dept.copyWith(currentServingTicketId: null),
          transaction: tx,
        );
      }

      return skipped;
    });

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.ticketSkipped,
      departmentId: updated.departmentId,
      ticketId: updated.id,
      ticketNumber: updated.ticketNumber,
      message: 'Token ${updated.ticketNumber} was skipped.',
    );

    return updated;
  }

  /// Pauses or resumes a department queue and optionally updates its banner.
  Future<Department> pauseQueue(
    Session session,
    int departmentId,
    bool isPaused, {
    String? announcementBanner,
  }) async {
    await requireStaffOrAdmin(session, departmentId: departmentId);

    final dept = await Department.db.findById(session, departmentId);
    if (dept == null) {
      throw QueueException(
        message: 'Department not found.',
        code: 'department_not_found',
      );
    }

    final updated = await Department.db.updateRow(
      session,
      dept.copyWith(isPaused: isPaused),
    );

    if (announcementBanner != null) {
      final settings = await QueueSettings.db.findFirstRow(
        session,
        where: (t) => t.departmentId.equals(departmentId),
      );
      final trimmed = announcementBanner.trim();
      if (settings != null) {
        await QueueSettings.db.updateRow(
          session,
          settings.copyWith(
            announcementBanner: trimmed.isEmpty ? null : trimmed,
            updatedAt: DateTime.now().toUtc(),
          ),
        );
      }
    }

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.queueStatusChanged,
      departmentId: departmentId,
      message: isPaused
          ? '${updated.name} queue has been paused.'
          : '${updated.name} queue has resumed.',
    );

    return updated;
  }

  /// Verifies a student's QR code payload (or exact token number) for staff check-in.
  Future<TicketPositionInfo> verifyQrToken(
    Session session,
    String qrPayload,
  ) async {
    final cleaned = qrPayload.trim();
    if (cleaned.isEmpty) {
      throw QueueException(
        message: 'Please enter or scan a valid QR code or token.',
        code: 'invalid_qr',
      );
    }

    QueueTicket? ticket = await QueueTicket.db.findFirstRow(
      session,
      where: (t) => t.qrCodeData.equals(cleaned),
    );

    ticket ??= await QueueTicket.db.findFirstRow(
      session,
      where: (t) =>
          t.ticketNumber.equals(cleaned.toUpperCase()) &
          (t.status.equals(TicketStatus.waiting) |
              t.status.equals(TicketStatus.called) |
              t.status.equals(TicketStatus.serving)),
      orderBy: (t) => t.createdAt.desc(),
    );

    if (ticket == null) {
      throw QueueException(
        message: 'No active ticket matched "$cleaned".',
        code: 'ticket_not_found',
      );
    }

    await requireStaffOrAdmin(session, departmentId: ticket.departmentId);
    return buildTicketPositionInfo(session, ticket);
  }
}
