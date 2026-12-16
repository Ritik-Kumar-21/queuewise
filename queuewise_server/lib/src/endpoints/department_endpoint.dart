import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/queue_helpers.dart';

/// Endpoint for browsing campus departments and live queue summaries.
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
}
