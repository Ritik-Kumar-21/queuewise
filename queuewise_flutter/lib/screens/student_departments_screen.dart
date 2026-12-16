// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:queuewise_client/queuewise_client.dart';

import '../client.dart';
import '../services/queue_stream_controller.dart';
import '../theme/queue_theme.dart';

/// Student home screen displaying campus departments, live queue lengths,
/// estimated wait times, and one-tap token generation.
class StudentDepartmentsScreen extends StatefulWidget {
  final QueueStreamController streamController;
  final VoidCallback onTicketCreated;

  const StudentDepartmentsScreen({
    super.key,
    required this.streamController,
    required this.onTicketCreated,
  });

  @override
  State<StudentDepartmentsScreen> createState() =>
      _StudentDepartmentsScreenState();
}

class _StudentDepartmentsScreenState extends State<StudentDepartmentsScreen> {
  List<DepartmentSummary> _departments = [];
  List<TicketPositionInfo> _activeTickets = [];
  bool _loading = true;
  String? _error;
  String _searchQuery = '';
  int? _joiningDepartmentId;

  @override
  void initState() {
    super.initState();
    widget.streamController.addListener(_onQueueEvent);
    _loadData();
  }

  @override
  void dispose() {
    widget.streamController.removeListener(_onQueueEvent);
    super.dispose();
  }

  void _onQueueEvent() {
    _loadData(silent: true);
  }

  Future<void> _loadData({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final results = await Future.wait([
        client.department.getSummaryList(),
        client.queue.getMyActiveTickets(),
      ]);
      if (!mounted) return;
      setState(() {
        _departments = results[0] as List<DepartmentSummary>;
        _activeTickets = results[1] as List<TicketPositionInfo>;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = formatQueueError(e);
      });
    }
  }

  Future<void> _promptJoinQueue(DepartmentSummary summary) async {
    final notesController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Join ${summary.department.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Currently waiting: ${summary.waitingCount} • Est. wait: ~${summary.estimatedWaitMinutes} min',
              style: const TextStyle(
                fontSize: 13,
                color: QueueColors.inkMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: notesController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Visit purpose (optional)',
                hintText: 'e.g., Bonafide certificate, book renewal',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Generate Token'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _joiningDepartmentId = summary.department.id);
    try {
      final created = await client.queue.joinQueue(
        summary.department.id!,
        notes: notesController.text,
      );
      if (!mounted) return;
      showQueueToast(
        context,
        'Token ${created.ticket.ticketNumber} generated for ${created.departmentName}!',
      );
      await _loadData(silent: true);
      widget.onTicketCreated();
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    } finally {
      if (mounted) {
        setState(() => _joiningDepartmentId = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _departments.where((d) {
      if (_searchQuery.trim().isEmpty) return true;
      final q = _searchQuery.toLowerCase();
      return d.department.name.toLowerCase().contains(q) ||
          d.department.location.toLowerCase().contains(q) ||
          d.department.code.toLowerCase().contains(q);
    }).toList();

    final activeByDept = <int, TicketPositionInfo>{
      for (final t in _activeTickets) t.ticket.departmentId: t,
    };

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1080),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Campus Service Desks',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Select a department to generate a digital token and track your turn live.',
                              style: TextStyle(
                                fontSize: 13,
                                color: QueueColors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Refresh queues',
                        onPressed: _loadData,
                        icon: const Icon(Icons.refresh_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (_activeTickets.isNotEmpty) ...[
                    _ActiveTicketBanner(
                      tickets: _activeTickets,
                      onOpenTicket: widget.onTicketCreated,
                    ),
                    const SizedBox(height: 16),
                  ],
                  TextField(
                    onChanged: (v) => setState(() => _searchQuery = v),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search_rounded),
                      hintText: 'Search departments, offices, or locations...',
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (_loading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (_error != null)
                    EmptyStateCard(
                      icon: Icons.error_outline,
                      title: 'Could not load departments',
                      subtitle: _error!,
                      action: FilledButton(
                        onPressed: _loadData,
                        child: const Text('Retry'),
                      ),
                    )
                  else if (filtered.isEmpty)
                    const EmptyStateCard(
                      icon: Icons.search_off_rounded,
                      title: 'No matching departments',
                      subtitle: 'Try another search term.',
                    )
                  else
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final cols = constraints.maxWidth >= 900
                            ? 3
                            : (constraints.maxWidth >= 580 ? 2 : 1);
                        const spacing = 14.0;
                        final cardWidth =
                            (constraints.maxWidth - spacing * (cols - 1)) /
                            cols;

                        return Wrap(
                          spacing: spacing,
                          runSpacing: spacing,
                          children: filtered.map((summary) {
                            return SizedBox(
                              width: cardWidth,
                              child: _DepartmentCard(
                                summary: summary,
                                activeTicket:
                                    activeByDept[summary.department.id],
                                isJoining:
                                    _joiningDepartmentId ==
                                    summary.department.id,
                                onJoin: () => _promptJoinQueue(summary),
                                onViewTicket: widget.onTicketCreated,
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveTicketBanner extends StatelessWidget {
  final List<TicketPositionInfo> tickets;
  final VoidCallback onOpenTicket;

  const _ActiveTicketBanner({
    required this.tickets,
    required this.onOpenTicket,
  });

  @override
  Widget build(BuildContext context) {
    final primary = tickets.first;
    final isCalled =
        primary.ticket.status == TicketStatus.called ||
        primary.ticket.status == TicketStatus.serving;

    return Card(
      color: isCalled ? QueueColors.amberSoft : QueueColors.primarySoft,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isCalled ? QueueColors.amber : QueueColors.primary,
          width: 1.2,
        ),
      ),
      child: InkWell(
        onTap: onOpenTicket,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: QueueColors.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  primary.ticket.ticketNumber,
                  style: monoTokenStyle(
                    fontSize: 22,
                    color: isCalled ? QueueColors.amber : QueueColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      primary.departmentName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      primary.ticket.status == TicketStatus.called
                          ? 'Your token is called! Head to the desk now.'
                          : primary.ticket.status == TicketStatus.serving
                          ? 'Currently being served.'
                          : '${primary.peopleAhead} ahead • ~${primary.estimatedWaitMinutes} min wait',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: QueueColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _DepartmentCard extends StatelessWidget {
  final DepartmentSummary summary;
  final TicketPositionInfo? activeTicket;
  final bool isJoining;
  final VoidCallback onJoin;
  final VoidCallback onViewTicket;

  const _DepartmentCard({
    required this.summary,
    required this.activeTicket,
    required this.isJoining,
    required this.onJoin,
    required this.onViewTicket,
  });

  @override
  Widget build(BuildContext context) {
    final dept = summary.department;
    final tokensDisabled = summary.settings?.allowNewTokens == false;
    final canJoin = !dept.isPaused && !tokensDisabled && activeTicket == null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: QueueColors.primarySoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    iconForDepartment(dept.iconName),
                    color: QueueColors.primary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dept.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        dept.location,
                        style: const TextStyle(
                          fontSize: 12,
                          color: QueueColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                if (dept.isPaused)
                  const StatusPill(
                    label: 'Paused',
                    background: QueueColors.amberSoft,
                    foreground: QueueColors.amber,
                  )
                else
                  StatusPill(
                    label: dept.code,
                    background: QueueColors.surfaceMuted,
                    foreground: QueueColors.ink,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              dept.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                color: QueueColors.inkMuted,
                height: 1.35,
              ),
            ),
            if (summary.settings?.announcementBanner != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: QueueColors.amberSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  summary.settings!.announcementBanner!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: QueueColors.amber,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: QueueColors.surfaceMuted,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _StatMini(
                    label: 'Waiting',
                    value: '${summary.waitingCount}',
                  ),
                  _StatMini(
                    label: 'Est. Wait',
                    value: '${summary.estimatedWaitMinutes}m',
                  ),
                  _StatMini(
                    label: 'Serving',
                    value: summary.currentlyServingToken ?? '—',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: activeTicket != null
                  ? OutlinedButton.icon(
                      onPressed: onViewTicket,
                      icon: const Icon(Icons.confirmation_number_outlined),
                      label: Text(
                        'View Ticket ${activeTicket!.ticket.ticketNumber}',
                      ),
                    )
                  : FilledButton.icon(
                      onPressed: canJoin && !isJoining ? onJoin : null,
                      icon: isJoining
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.add_circle_outline_rounded),
                      label: Text(
                        dept.isPaused
                            ? 'Queue Paused'
                            : tokensDisabled
                            ? 'Tokens Closed'
                            : 'Get Digital Token',
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatMini extends StatelessWidget {
  final String label;
  final String value;

  const _StatMini({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: QueueColors.inkMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: monoTokenStyle(fontSize: 15),
        ),
      ],
    );
  }
}
