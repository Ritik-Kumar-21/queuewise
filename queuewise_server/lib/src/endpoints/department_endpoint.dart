import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/queue_helpers.dart';

/// Endpoint for browsing campus departments, live queue summaries, and
/// the public lobby "Now Serving" display board.
class DepartmentEndpoint extends Endpoint {
  /// Returns all active campus departments ordered by ID.
  Future<List<Department>> getAll(Session session) async {
    return Department.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.id,
    );
  }

  /// Returns active departments enriched with live waiting counts and wait estimates.
  Future<List<DepartmentSummary>> getSummaryList(Session session) async {
    final departments = await getAll(session);
    final summaries = <DepartmentSummary>[];

    for (final dept in departments) {
      final settings = await QueueSettings.db.findFirstRow(
        session,
        where: (t) => t.departmentId.equals(dept.id!),
      );
      final waitingCount = await QueueTicket.db.count(
        session,
        where: (t) =>
            t.departmentId.equals(dept.id!) &
            (t.status.equals(TicketStatus.waiting) |
                t.status.equals(TicketStatus.called)),
      );
      QueueTicket? serving;
      if (dept.currentServingTicketId != null) {
        serving = await QueueTicket.db.findById(
          session,
          dept.currentServingTicketId!,
        );
      }
      final serviceMins = await computeEffectiveServiceMinutes(session, dept);
      final servingOffset = serving != null ? 1 : 0;
      final estWait = (waitingCount + servingOffset) * serviceMins;

      summaries.add(
        DepartmentSummary(
          department: dept,
          settings: settings,
          waitingCount: waitingCount,
          estimatedWaitMinutes: waitingCount == 0 && serving == null
              ? 0
              : estWait,
          currentlyServingToken: serving?.ticketNumber,
        ),
      );
    }

    return summaries;
  }

  /// Public read-only snapshot for campus lobby / TV display boards.
  Future<List<LobbyBoardItem>> getLobbyBoard(Session session) async {
    final departments = await getAll(session);
    final items = <LobbyBoardItem>[];

    for (final dept in departments) {
      QueueTicket? serving;
      if (dept.currentServingTicketId != null) {
        serving = await QueueTicket.db.findById(
          session,
          dept.currentServingTicketId!,
        );
      }

      final calledTickets = await QueueTicket.db.find(
        session,
        where: (t) =>
            t.departmentId.equals(dept.id!) &
            t.status.equals(TicketStatus.called),
        orderBy: (t) => t.sequenceNumber,
        limit: 4,
      );

      final waitingCount = await QueueTicket.db.count(
        session,
        where: (t) =>
            t.departmentId.equals(dept.id!) &
            t.status.equals(TicketStatus.waiting),
      );

      final serviceMins = await computeEffectiveServiceMinutes(session, dept);
      final servingOffset = serving != null ? 1 : 0;
      final estWait = waitingCount == 0 && serving == null
          ? 0
          : (waitingCount + servingOffset) * serviceMins;

      items.add(
        LobbyBoardItem(
          department: dept,
          currentlyServingToken: serving?.ticketNumber,
          calledTokens: calledTickets.map((t) => t.ticketNumber).toList(),
          waitingCount: waitingCount,
          estimatedWaitMinutes: estWait,
        ),
      );
    }

    return items;
  }

  /// Public live update stream for kiosk / lobby display screens.
  Stream<QueueUpdateEvent> watchLobbyUpdates(Session session) async* {
    final stream = session.messages.createStream<QueueUpdateEvent>(
      queueUpdatesChannel,
    );
    await for (final event in stream) {
      yield event;
    }
  }
}
