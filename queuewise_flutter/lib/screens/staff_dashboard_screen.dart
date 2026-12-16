// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:queuewise_client/queuewise_client.dart';

import '../client.dart';
import '../services/queue_stream_controller.dart';
import '../theme/queue_theme.dart';

/// Staff queue control center: select department, call next token,
/// mark serving/completed/skipped, pause/resume queue, and verify QR codes.
class StaffDashboardScreen extends StatefulWidget {
  final QueueStreamController streamController;

  const StaffDashboardScreen({
    super.key,
    required this.streamController,
  });

  @override
  State<StaffDashboardScreen> createState() => _StaffDashboardScreenState();
}

class _StaffDashboardScreenState extends State<StaffDashboardScreen> {
  List<Department> _departments = [];
  int? _selectedDeptId;
  StaffDashboardData? _dashboard;
  bool _loading = true;
  bool _busyAction = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.streamController.addListener(_onQueueEvent);
    _initDepartments();
  }

  @override
  void dispose() {
    widget.streamController.removeListener(_onQueueEvent);
    super.dispose();
  }

  void _onQueueEvent() {
    if (_selectedDeptId != null) {
      _loadDashboard(_selectedDeptId!, silent: true);
    }
  }

  Future<void> _initDepartments() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final depts = await client.staff.getManagedDepartments();
      if (!mounted) return;
      if (depts.isEmpty) {
        setState(() {
          _departments = [];
          _loading = false;
        });
        return;
      }
      final targetId = _selectedDeptId ?? depts.first.id!;
      setState(() {
        _departments = depts;
        _selectedDeptId = targetId;
      });
      await _loadDashboard(targetId);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = formatQueueError(e);
      });
    }
  }

  Future<void> _loadDashboard(int departmentId, {bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final data = await client.staff.getDashboard(departmentId);
      if (!mounted) return;
      setState(() {
        _dashboard = data;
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

  Future<void> _runStaffAction(
    Future<void> Function() action, {
    String? successMessage,
  }) async {
    setState(() => _busyAction = true);
    try {
      await action();
      if (!mounted) return;
      if (successMessage != null) {
        showQueueToast(context, successMessage);
      }
      if (_selectedDeptId != null) {
        await _loadDashboard(_selectedDeptId!, silent: true);
      }
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    } finally {
      if (mounted) {
        setState(() => _busyAction = false);
      }
    }
  }

  Future<void> _togglePause(StaffDashboardData data) async {
    final willPause = !data.department.isPaused;
    final bannerController = TextEditingController(
      text: data.settings?.announcementBanner ?? '',
    );

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          willPause
              ? 'Pause ${data.department.name}?'
              : 'Resume ${data.department.name}?',
        ),
        content: TextField(
          controller: bannerController,
          decoration: const InputDecoration(
            labelText: 'Announcement banner (optional)',
            hintText: 'e.g., Counter closed for lunch until 2:00 PM',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(willPause ? 'Pause Queue' : 'Resume Queue'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    await _runStaffAction(
      () => client.staff.pauseQueue(
        data.department.id!,
        willPause,
        announcementBanner: bannerController.text,
      ),
      successMessage: willPause
          ? 'Queue paused.'
          : 'Queue resumed and accepting tokens.',
    );
  }

  Future<void> _openQrVerificationDialog() async {
    final codeController = TextEditingController();
    TicketPositionInfo? verifiedTicket;
    String? verifyError;
    bool checking = false;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Verify Student Token / QR'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: codeController,
                  decoration: const InputDecoration(
                    labelText: 'QR payload or token number',
                    hintText: 'Paste QR string or enter token (e.g. L003)',
                  ),
                ),
                const SizedBox(height: 12),
                if (verifyError != null)
                  Text(
                    verifyError!,
                    style: const TextStyle(
                      color: QueueColors.danger,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                if (verifiedTicket != null) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: QueueColors.emeraldSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              verifiedTicket!.ticket.ticketNumber,
                              style: monoTokenStyle(
                                fontSize: 22,
                                color: QueueColors.emerald,
                              ),
                            ),
                            const Spacer(),
                            StatusPill.forTicketStatus(
                              verifiedTicket!.ticket.status,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${verifiedTicket!.ticket.studentName} (${verifiedTicket!.ticket.studentCampusId})',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        if (verifiedTicket!.ticket.notes != null)
                          Text(
                            'Note: ${verifiedTicket!.ticket.notes}',
                            style: const TextStyle(fontSize: 12),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Close'),
            ),
            if (verifiedTicket != null &&
                (verifiedTicket!.ticket.status == TicketStatus.waiting ||
                    verifiedTicket!.ticket.status == TicketStatus.called))
              FilledButton(
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  await _runStaffAction(
                    () => client.staff.markServing(verifiedTicket!.ticket.id!),
                    successMessage:
                        'Marked ${verifiedTicket!.ticket.ticketNumber} as serving.',
                  );
                },
                child: const Text('Check In & Serve'),
              ),
            FilledButton(
              onPressed: checking
                  ? null
                  : () async {
                      setDialogState(() {
                        checking = true;
                        verifyError = null;
                      });
                      try {
                        final res = await client.staff.verifyQrToken(
                          codeController.text,
                        );
                        setDialogState(() {
                          verifiedTicket = res;
                          checking = false;
                        });
                      } catch (e) {
                        setDialogState(() {
                          verifiedTicket = null;
                          verifyError = formatQueueError(e);
                          checking = false;
                        });
                      }
                    },
              child: Text(checking ? 'Checking...' : 'Verify'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _dashboard;

    return RefreshIndicator(
      onRefresh: () async {
        if (_selectedDeptId != null) {
          await _loadDashboard(_selectedDeptId!);
        } else {
          await _initDepartments();
        }
      },
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1080),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Staff Queue Desk',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (_departments.isNotEmpty)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            DropdownButton<int>(
                              value: _selectedDeptId,
                              items: _departments
                                  .map(
                                    (d) => DropdownMenuItem(
                                      value: d.id,
                                      child: Text('${d.code} • ${d.name}'),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _selectedDeptId = value);
                                  _loadDashboard(value);
                                }
                              },
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: _openQrVerificationDialog,
                              icon: const Icon(Icons.qr_code_scanner_rounded),
                              label: const Text('Verify QR'),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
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
                      title: 'Staff dashboard unavailable',
                      subtitle: _error!,
                      action: FilledButton(
                        onPressed: _initDepartments,
                        child: const Text('Retry'),
                      ),
                    )
                  else if (_departments.isEmpty || data == null)
                    const EmptyStateCard(
                      icon: Icons.badge_outlined,
                      title: 'No assigned departments',
                      subtitle:
                          'Ask an administrator to assign you to a campus department.',
                    )
                  else ...[
                    _buildControlsBanner(data),
                    const SizedBox(height: 16),
                    _buildKpiGrid(data),
                    const SizedBox(height: 16),
                    _buildServingAndCalledSection(data),
                    const SizedBox(height: 16),
                    _buildWaitingList(data),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlsBanner(StaffDashboardData data) {
    final isPaused = data.department.isPaused;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                StatusPill(
                  label: isPaused ? 'Queue Paused' : 'Queue Open',
                  background: isPaused
                      ? QueueColors.amberSoft
                      : QueueColors.emeraldSoft,
                  foreground: isPaused
                      ? QueueColors.amber
                      : QueueColors.emerald,
                  icon: isPaused
                      ? Icons.pause_circle_outline_rounded
                      : Icons.play_circle_outline_rounded,
                ),
                const SizedBox(width: 12),
                Text(
                  '${data.waitingTickets.length} waiting in line',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: QueueColors.inkMuted,
                  ),
                ),
              ],
            ),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: _busyAction ? null : () => _togglePause(data),
                  icon: Icon(
                    isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                  ),
                  label: Text(isPaused ? 'Resume Queue' : 'Pause Queue'),
                ),
                FilledButton.icon(
                  onPressed: _busyAction || data.waitingTickets.isEmpty
                      ? null
                      : () => _runStaffAction(
                          () async {
                            final next = await client.staff.callNext(
                              data.department.id!,
                            );
                            if (next != null && mounted) {
                              showQueueToast(
                                context,
                                'Called token ${next.ticketNumber}',
                              );
                            }
                          },
                        ),
                  icon: const Icon(Icons.campaign_outlined),
                  label: const Text('Call Next Token'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKpiGrid(StaffDashboardData data) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth >= 780 ? 4 : 2;
        const spacing = 12.0;
        final width = (constraints.maxWidth - spacing * (cols - 1)) / cols;
        final items = [
          KpiCard(
            label: 'Waiting Now',
            value: '${data.waitingTickets.length}',
            icon: Icons.hourglass_bottom_rounded,
            accent: QueueColors.primary,
          ),
          KpiCard(
            label: 'Called',
            value: '${data.calledTickets.length}',
            icon: Icons.notifications_active_outlined,
            accent: QueueColors.amber,
          ),
          KpiCard(
            label: 'Completed Today',
            value: '${data.completedTodayCount}',
            icon: Icons.task_alt_rounded,
            accent: QueueColors.emerald,
          ),
          KpiCard(
            label: 'Avg Wait (min)',
            value: data.avgWaitMinutesToday.toStringAsFixed(1),
            icon: Icons.schedule_rounded,
            accent: QueueColors.inkMuted,
          ),
        ];
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: items.map((w) => SizedBox(width: width, child: w)).toList(),
        );
      },
    );
  }

  Widget _buildServingAndCalledSection(StaffDashboardData data) {
    final serving = data.currentlyServing;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Active Counter',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            if (serving != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: QueueColors.emeraldSoft.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: QueueColors.emerald),
                ),
                child: Wrap(
                  spacing: 14,
                  runSpacing: 12,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          serving.ticketNumber,
                          style: monoTokenStyle(
                            fontSize: 30,
                            color: QueueColors.emerald,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              serving.studentName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              'ID: ${serving.studentCampusId}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: QueueColors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: _busyAction
                              ? null
                              : () => _runStaffAction(
                                  () => client.staff.skipTicket(serving.id!),
                                  successMessage:
                                      'Skipped ${serving.ticketNumber}.',
                                ),
                          child: const Text('Skip'),
                        ),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: QueueColors.emerald,
                          ),
                          onPressed: _busyAction
                              ? null
                              : () => _runStaffAction(
                                  () =>
                                      client.staff.completeTicket(serving.id!),
                                  successMessage:
                                      'Completed ${serving.ticketNumber}!',
                                ),
                          icon: const Icon(Icons.check_rounded),
                          label: const Text('Mark Completed'),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            else
              const Text(
                'No token is currently serving at the desk.',
                style: TextStyle(fontSize: 13, color: QueueColors.inkMuted),
              ),
            if (data.calledTickets.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text(
                'Called — Waiting at Desk',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              for (final ticket in data.calledTickets) ...[
                _StaffTicketRow(
                  ticket: ticket,
                  busy: _busyAction,
                  primaryLabel: 'Start Serving',
                  onPrimary: () => _runStaffAction(
                    () => client.staff.markServing(ticket.id!),
                    successMessage: 'Serving ${ticket.ticketNumber}.',
                  ),
                  onComplete: () => _runStaffAction(
                    () => client.staff.completeTicket(ticket.id!),
                    successMessage: 'Completed ${ticket.ticketNumber}.',
                  ),
                  onSkip: () => _runStaffAction(
                    () => client.staff.skipTicket(ticket.id!),
                    successMessage: 'Skipped ${ticket.ticketNumber}.',
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildWaitingList(StaffDashboardData data) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Waiting Queue (${data.waitingTickets.length})',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            if (data.waitingTickets.isEmpty)
              const Text(
                'The waiting queue is empty.',
                style: TextStyle(fontSize: 13, color: QueueColors.inkMuted),
              )
            else
              for (final ticket in data.waitingTickets) ...[
                _StaffTicketRow(
                  ticket: ticket,
                  busy: _busyAction,
                  primaryLabel: 'Serve Now',
                  onPrimary: () => _runStaffAction(
                    () => client.staff.markServing(ticket.id!),
                    successMessage: 'Serving ${ticket.ticketNumber}.',
                  ),
                  onComplete: () => _runStaffAction(
                    () => client.staff.completeTicket(ticket.id!),
                    successMessage: 'Completed ${ticket.ticketNumber}.',
                  ),
                  onSkip: () => _runStaffAction(
                    () => client.staff.skipTicket(ticket.id!),
                    successMessage: 'Skipped ${ticket.ticketNumber}.',
                  ),
                ),
                const SizedBox(height: 8),
              ],
          ],
        ),
      ),
    );
  }
}

class _StaffTicketRow extends StatelessWidget {
  final QueueTicket ticket;
  final bool busy;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final VoidCallback onComplete;
  final VoidCallback onSkip;

  const _StaffTicketRow({
    required this.ticket,
    required this.busy,
    required this.primaryLabel,
    required this.onPrimary,
    required this.onComplete,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: QueueColors.surfaceMuted,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 8,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: QueueColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: QueueColors.border),
                ),
                child: Text(
                  ticket.ticketNumber,
                  style: monoTokenStyle(fontSize: 17),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ticket.studentName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    'ID: ${ticket.studentCampusId}${ticket.notes != null ? ' • ${ticket.notes}' : ''}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: QueueColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Wrap(
            spacing: 6,
            children: [
              OutlinedButton(
                onPressed: busy ? null : onSkip,
                child: const Text('Skip'),
              ),
              OutlinedButton(
                onPressed: busy ? null : onComplete,
                child: const Text('Complete'),
              ),
              FilledButton(
                onPressed: busy ? null : onPrimary,
                child: Text(primaryLabel),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
