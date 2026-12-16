import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Shared pub/sub channel for real-time queue events.
const String queueUpdatesChannel = 'queuewise-updates';

/// Server-side scope names for role enforcement.
class QueueScopes {
  static const staff = Scope('staff');
  static const admin = Scope.admin;
}

/// Ensures the current session is authenticated and returns its [CampusUser],
/// lazily creating a default `student` profile if one does not yet exist.
Future<CampusUser> requireCampusUser(
  Session session, {
  Transaction? transaction,
}) async {
  final authInfo = session.authenticated;
  if (authInfo == null) {
    throw QueueException(
      message: 'Authentication required.',
      code: 'unauthenticated',
    );
  }

  final authUserId = authInfo.authUserId;
  final existing = await CampusUser.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
    transaction: transaction,
  );
  if (existing != null) {
    return existing;
  }

  final profile = await authInfo.userProfile(session);
  final fallbackName = profile?.fullName?.trim().isNotEmpty == true
      ? profile!.fullName!.trim()
      : (profile?.email?.split('@').first ?? 'Campus Student');
  final shortSuffix = authUserId.toString().substring(0, 6).toUpperCase();
  final role = authInfo.scopes.contains(Scope.admin)
      ? UserRole.admin
      : (authInfo.scopes.contains(QueueScopes.staff)
            ? UserRole.staff
            : UserRole.student);

  return await CampusUser.db.insertRow(
    session,
    CampusUser(
      authUserId: authUserId,
      fullName: fallbackName,
      campusId: 'STU-$shortSuffix',
      role: role,
    ),
    transaction: transaction,
  );
}

/// Verifies the caller has staff or admin privileges (and department access
/// when [departmentId] is supplied).
Future<CampusUser> requireStaffOrAdmin(
  Session session, {
  int? departmentId,
  Transaction? transaction,
}) async {
  final user = await requireCampusUser(session, transaction: transaction);
  final scopes = session.authenticated?.scopes ?? <Scope>{};
  final isAdmin = user.role == UserRole.admin || scopes.contains(Scope.admin);
  if (isAdmin) {
    return user;
  }

  final isStaff =
      user.role == UserRole.staff || scopes.contains(QueueScopes.staff);
  if (!isStaff) {
    throw QueueException(
      message: 'Staff or admin privileges are required for this action.',
      code: 'forbidden',
    );
  }

  if (departmentId != null) {
    final staffProfile = await StaffProfile.db.findFirstRow(
      session,
      where: (t) =>
          t.authUserId.equals(user.authUserId) &
          t.departmentId.equals(departmentId) &
          t.isActive.equals(true),
      transaction: transaction,
    );
    final assignedMatch = user.assignedDepartmentId == departmentId;
    if (staffProfile == null && !assignedMatch) {
      throw QueueException(
        message: 'You are not assigned to manage this department.',
        code: 'forbidden_department',
      );
    }
  }

  return user;
}

/// Verifies the caller has admin privileges.
Future<CampusUser> requireAdmin(
  Session session, {
  Transaction? transaction,
}) async {
  final user = await requireCampusUser(session, transaction: transaction);
  final scopes = session.authenticated?.scopes ?? <Scope>{};
  if (user.role != UserRole.admin && !scopes.contains(Scope.admin)) {
    throw QueueException(
      message: 'Administrator privileges are required.',
      code: 'forbidden_admin',
    );
  }
  return user;
}

/// Generates a verifiable, URL-safe QR payload string for a ticket.
String buildQrPayload({
  required int departmentId,
  required String ticketNumber,
  required int sequenceNumber,
}) {
  final raw =
      '$departmentId:$ticketNumber:$sequenceNumber:${DateTime.now().microsecondsSinceEpoch}';
  final encoded = base64Url.encode(utf8.encode(raw)).replaceAll('=', '');
  return 'QW-$ticketNumber-$encoded';
}

/// Computes effective service duration in minutes using recent completed
/// tickets when available, falling back to [department.avgServiceMinutes].
Future<int> computeEffectiveServiceMinutes(
  Session session,
  Department department, {
  Transaction? transaction,
}) async {
  final recentCompleted = await QueueTicket.db.find(
    session,
    where: (t) =>
        t.departmentId.equals(department.id!) &
        t.status.equals(TicketStatus.completed),
    orderBy: (t) => t.completedAt.desc(),
    limit: 10,
    transaction: transaction,
  );

  final durations = <double>[];
  for (final t in recentCompleted) {
    if (t.servingStartedAt != null && t.completedAt != null) {
      final mins =
          t.completedAt!.difference(t.servingStartedAt!).inSeconds / 60.0;
      if (mins >= 0.5 && mins <= 60.0) {
        durations.add(mins);
      }
    }
  }

  if (durations.length >= 3) {
    final avg = durations.reduce((a, b) => a + b) / durations.length;
    return max(1, avg.round());
  }
  return max(1, department.avgServiceMinutes);
}

/// Counts active tickets ahead of [ticket] in the same department.
Future<int> computePeopleAhead(
  Session session,
  QueueTicket ticket, {
  Transaction? transaction,
}) async {
  if (ticket.status != TicketStatus.waiting) {
    return 0;
  }

  final waitingBefore = await QueueTicket.db.count(
    session,
    where: (t) =>
        t.departmentId.equals(ticket.departmentId) &
        t.status.equals(TicketStatus.waiting) &
        (t.sequenceNumber < ticket.sequenceNumber),
    transaction: transaction,
  );
  final calledCount = await QueueTicket.db.count(
    session,
    where: (t) =>
        t.departmentId.equals(ticket.departmentId) &
        t.status.equals(TicketStatus.called),
    transaction: transaction,
  );
  return waitingBefore + calledCount;
}

/// Builds a full [TicketPositionInfo] snapshot for a [QueueTicket].
Future<TicketPositionInfo> buildTicketPositionInfo(
  Session session,
  QueueTicket ticket, {
  Department? department,
  QueueSettings? settings,
  Transaction? transaction,
}) async {
  final dept =
      department ??
      await Department.db.findById(
        session,
        ticket.departmentId,
        transaction: transaction,
      );
  if (dept == null) {
    throw QueueException(
      message: 'Department not found for ticket.',
      code: 'department_not_found',
    );
  }

  final deptSettings =
      settings ??
      await QueueSettings.db.findFirstRow(
        session,
        where: (t) => t.departmentId.equals(dept.id!),
        transaction: transaction,
      );

  QueueTicket? servingTicket;
  if (dept.currentServingTicketId != null) {
    servingTicket = await QueueTicket.db.findById(
      session,
      dept.currentServingTicketId!,
      transaction: transaction,
    );
  }

  final peopleAhead = await computePeopleAhead(
    session,
    ticket,
    transaction: transaction,
  );
  final serviceMins = await computeEffectiveServiceMinutes(
    session,
    dept,
    transaction: transaction,
  );

  int estimatedWait = 0;
  if (ticket.status == TicketStatus.waiting) {
    final servingOffset = servingTicket != null ? 1 : 0;
    estimatedWait = (peopleAhead + servingOffset) * serviceMins;
  }

  final feedbackExists =
      ticket.id != null &&
      await QueueFeedback.db.findFirstRow(
            session,
            where: (t) => t.ticketId.equals(ticket.id!),
            transaction: transaction,
          ) !=
          null;

  return TicketPositionInfo(
    ticket: ticket,
    departmentName: dept.name,
    departmentCode: dept.code,
    departmentLocation: dept.location,
    isDepartmentPaused: dept.isPaused,
    announcementBanner: deptSettings?.announcementBanner,
    peopleAhead: peopleAhead,
    estimatedWaitMinutes: estimatedWait,
    currentlyServingToken: servingTicket?.ticketNumber,
    hasFeedback: feedbackExists,
  );
}

/// Broadcasts a real-time queue event to all subscribed clients.
Future<void> broadcastQueueEvent(
  Session session, {
  required QueueEventType eventType,
  required int departmentId,
  int? ticketId,
  String? ticketNumber,
  required String message,
}) async {
  await session.messages.postMessage(
    queueUpdatesChannel,
    QueueUpdateEvent(
      eventType: eventType,
      departmentId: departmentId,
      ticketId: ticketId,
      ticketNumber: ticketNumber,
      message: message,
      timestamp: DateTime.now().toUtc(),
    ),
  );
}

/// Returns the UTC start of the current local day.
DateTime startOfTodayUtc() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day).toUtc();
}
