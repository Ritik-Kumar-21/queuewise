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
    final createdTicket = await createQueueTicketAtomic(
      session,
      user: user,
      departmentId: departmentId,
      notes: notes,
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
