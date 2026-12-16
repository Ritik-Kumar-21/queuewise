import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/queue_helpers.dart';

/// Student-facing queue endpoint for joining queues, tracking live positions,
/// cancelling tickets, submitting feedback, and streaming real-time updates.
class QueueEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Atomically generates a sequential digital token for [departmentId].
  Future<TicketPositionInfo> joinQueue(
    Session session,
    int departmentId, {
    String? notes,
  }) async {
    final user = await requireCampusUser(session);
    final trimmedNotes = notes?.trim();

    final createdTicket = await session.db.transaction((tx) async {
      final deptRows = await Department.db.find(
        session,
        where: (t) => t.id.equals(departmentId),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      final dept = deptRows.firstOrNull;
      if (dept == null || !dept.isActive) {
        throw QueueException(
          message: 'This department is not currently active.',
          code: 'department_inactive',
        );
      }
      if (dept.isPaused) {
        throw QueueException(
          message: '${dept.name} queue is currently paused.',
          code: 'queue_paused',
        );
      }

      final settings = await QueueSettings.db.findFirstRow(
        session,
        where: (t) => t.departmentId.equals(dept.id!),
        transaction: tx,
      );
      if (settings != null && !settings.allowNewTokens) {
        throw QueueException(
          message: '${dept.name} is not issuing new tokens right now.',
          code: 'tokens_disabled',
        );
      }

      final existingActive = await QueueTicket.db.findFirstRow(
        session,
        where: (t) =>
            t.departmentId.equals(dept.id!) &
            t.studentAuthUserId.equals(user.authUserId) &
            (t.status.equals(TicketStatus.waiting) |
                t.status.equals(TicketStatus.called) |
                t.status.equals(TicketStatus.serving)),
        transaction: tx,
      );
      if (existingActive != null) {
        throw QueueException(
          message:
              'You already have an active ticket (${existingActive.ticketNumber}) in ${dept.name}.',
          code: 'duplicate_ticket',
        );
      }

      final activeWaiting = await QueueTicket.db.count(
        session,
        where: (t) =>
            t.departmentId.equals(dept.id!) &
            t.status.equals(TicketStatus.waiting),
        transaction: tx,
      );
      if (settings != null && activeWaiting >= settings.maxQueueSize) {
        throw QueueException(
          message: '${dept.name} has reached its maximum queue capacity.',
          code: 'queue_full',
        );
      }

      final seq = dept.nextTokenNumber;
      final tokenCode = '${dept.code}${seq.toString().padLeft(3, '0')}';
      final serviceMins = await computeEffectiveServiceMinutes(
        session,
        dept,
        transaction: tx,
      );
      final servingOffset = dept.currentServingTicketId != null ? 1 : 0;
      final estWait = (activeWaiting + servingOffset) * serviceMins;

      final inserted = await QueueTicket.db.insertRow(
        session,
        QueueTicket(
          ticketNumber: tokenCode,
          sequenceNumber: seq,
          departmentId: dept.id!,
          studentAuthUserId: user.authUserId,
          studentName: user.fullName,
          studentCampusId: user.campusId,
          notes: trimmedNotes?.isEmpty == true ? null : trimmedNotes,
          status: TicketStatus.waiting,
          qrCodeData: buildQrPayload(
            departmentId: dept.id!,
            ticketNumber: tokenCode,
            sequenceNumber: seq,
          ),
          estimatedWaitMinutes: estWait,
        ),
        transaction: tx,
      );

      await Department.db.updateRow(
        session,
        dept.copyWith(nextTokenNumber: seq + 1),
        transaction: tx,
      );

      return inserted;
    });

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.ticketCreated,
      departmentId: createdTicket.departmentId,
      ticketId: createdTicket.id,
      ticketNumber: createdTicket.ticketNumber,
      message: 'New token ${createdTicket.ticketNumber} joined the queue.',
    );

    return buildTicketPositionInfo(session, createdTicket);
  }

  /// Returns all active tickets (waiting, called, or serving) for the user.
  Future<List<TicketPositionInfo>> getMyActiveTickets(Session session) async {
    final user = await requireCampusUser(session);
    final tickets = await QueueTicket.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(user.authUserId) &
          (t.status.equals(TicketStatus.waiting) |
              t.status.equals(TicketStatus.called) |
              t.status.equals(TicketStatus.serving)),
      orderBy: (t) => t.createdAt.desc(),
    );

    final results = <TicketPositionInfo>[];
    for (final ticket in tickets) {
      results.add(await buildTicketPositionInfo(session, ticket));
    }
    return results;
  }

  /// Returns the user's specified ticket or their most recent active ticket.
  Future<TicketPositionInfo?> getMyTicket(
    Session session, {
    int? ticketId,
  }) async {
    final user = await requireCampusUser(session);
    final ticket = ticketId != null
        ? await QueueTicket.db.findById(session, ticketId)
        : await QueueTicket.db.findFirstRow(
            session,
            where: (t) =>
                t.studentAuthUserId.equals(user.authUserId) &
                (t.status.equals(TicketStatus.waiting) |
                    t.status.equals(TicketStatus.called) |
                    t.status.equals(TicketStatus.serving)),
            orderBy: (t) => t.createdAt.desc(),
          );

    if (ticket == null) {
      return null;
    }
    if (ticket.studentAuthUserId != user.authUserId &&
        user.role == UserRole.student) {
      throw QueueException(
        message: 'You do not have access to this ticket.',
        code: 'forbidden_ticket',
      );
    }
    return buildTicketPositionInfo(session, ticket);
  }

  /// Returns live position and wait-time details for [ticketId].
  Future<TicketPositionInfo> getPosition(
    Session session,
    int ticketId,
  ) async {
    final user = await requireCampusUser(session);
    final ticket = await QueueTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw QueueException(
        message: 'Ticket not found.',
        code: 'ticket_not_found',
      );
    }
    if (ticket.studentAuthUserId != user.authUserId &&
        user.role == UserRole.student) {
      throw QueueException(
        message: 'You do not have access to this ticket.',
        code: 'forbidden_ticket',
      );
    }
    return buildTicketPositionInfo(session, ticket);
  }

  /// Cancels an active waiting or called ticket owned by the signed-in user.
  Future<QueueTicket> cancelTicket(Session session, int ticketId) async {
    final user = await requireCampusUser(session);
    final ticket = await QueueTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw QueueException(
        message: 'Ticket not found.',
        code: 'ticket_not_found',
      );
    }
    if (ticket.studentAuthUserId != user.authUserId) {
      throw QueueException(
        message: 'Only the ticket owner can cancel this token.',
        code: 'forbidden_ticket',
      );
    }
    if (ticket.status != TicketStatus.waiting &&
        ticket.status != TicketStatus.called) {
      throw QueueException(
        message: 'Only waiting or called tickets can be cancelled.',
        code: 'invalid_status',
      );
    }

    final updated = await QueueTicket.db.updateRow(
      session,
      ticket.copyWith(
        status: TicketStatus.cancelled,
        completedAt: DateTime.now().toUtc(),
      ),
    );

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.ticketCancelled,
      departmentId: updated.departmentId,
      ticketId: updated.id,
      ticketNumber: updated.ticketNumber,
      message: 'Token ${updated.ticketNumber} was cancelled.',
    );

    return updated;
  }

  /// Returns the signed-in student's past and active ticket history.
  Future<List<TicketPositionInfo>> getHistory(Session session) async {
    final user = await requireCampusUser(session);
    final tickets = await QueueTicket.db.find(
      session,
      where: (t) => t.studentAuthUserId.equals(user.authUserId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );

    final results = <TicketPositionInfo>[];
    for (final ticket in tickets) {
      results.add(await buildTicketPositionInfo(session, ticket));
    }
    return results;
  }

  /// Submits a 1–5 star feedback rating for a completed ticket.
  Future<QueueFeedback> submitFeedback(
    Session session, {
    required int ticketId,
    required int rating,
    String? comment,
  }) async {
    final user = await requireCampusUser(session);
    if (rating < 1 || rating > 5) {
      throw QueueException(
        message: 'Rating must be between 1 and 5.',
        code: 'invalid_rating',
      );
    }

    final ticket = await QueueTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw QueueException(
        message: 'Ticket not found.',
        code: 'ticket_not_found',
      );
    }
    if (ticket.studentAuthUserId != user.authUserId) {
      throw QueueException(
        message: 'You can only rate your own tickets.',
        code: 'forbidden_ticket',
      );
    }
    if (ticket.status != TicketStatus.completed) {
      throw QueueException(
        message:
            'Feedback can only be submitted after your visit is completed.',
        code: 'ticket_not_completed',
      );
    }

    final existing = await QueueFeedback.db.findFirstRow(
      session,
      where: (t) => t.ticketId.equals(ticketId),
    );
    if (existing != null) {
      throw QueueException(
        message: 'Feedback has already been submitted for this ticket.',
        code: 'duplicate_feedback',
      );
    }

    final trimmedComment = comment?.trim();
    return QueueFeedback.db.insertRow(
      session,
      QueueFeedback(
        ticketId: ticketId,
        departmentId: ticket.departmentId,
        studentAuthUserId: user.authUserId,
        rating: rating,
        comment: trimmedComment?.isEmpty == true ? null : trimmedComment,
      ),
    );
  }

  /// Streams real-time queue state change events to connected clients.
  Stream<QueueUpdateEvent> watchUpdates(Session session) async* {
    final stream = session.messages.createStream<QueueUpdateEvent>(
      queueUpdatesChannel,
    );
    await for (final event in stream) {
      yield event;
    }
  }
}
