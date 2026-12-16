// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:queuewise_client/queuewise_client.dart';

import '../client.dart';
import '../services/queue_stream_controller.dart';
import '../theme/queue_theme.dart';

/// Live queue ticket tracker displaying token number, queue position,
/// estimated wait time, scannable QR pass, and ticket cancellation.
class StudentTicketScreen extends StatefulWidget {
  final QueueStreamController streamController;
  final VoidCallback onBrowseDepartments;

  const StudentTicketScreen({
    super.key,
    required this.streamController,
    required this.onBrowseDepartments,
  });

  @override
  State<StudentTicketScreen> createState() => _StudentTicketScreenState();
}

class _StudentTicketScreenState extends State<StudentTicketScreen> {
  List<TicketPositionInfo> _tickets = [];
  bool _loading = true;
  String? _error;
  int? _cancellingId;

  @override
  void initState() {
    super.initState();
    widget.streamController.addListener(_onQueueEvent);
    _loadTickets();
  }

  @override
  void dispose() {
    widget.streamController.removeListener(_onQueueEvent);
    super.dispose();
  }

  void _onQueueEvent() {
    _loadTickets(silent: true);
  }

  Future<void> _loadTickets({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final list = await client.queue.getMyActiveTickets();
      if (!mounted) return;
      setState(() {
        _tickets = list;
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

  Future<void> _cancelTicket(TicketPositionInfo info) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Cancel ${info.ticket.ticketNumber}?'),
        content: Text(
          'You will lose your spot in ${info.departmentName}. You can always join again later.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep Spot'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: QueueColors.danger),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Cancel Token'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _cancellingId = info.ticket.id);
    try {
      await client.queue.cancelTicket(info.ticket.id!);
      if (!mounted) return;
      showQueueToast(context, 'Token ${info.ticket.ticketNumber} cancelled.');
      await _loadTickets(silent: true);
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    } finally {
      if (mounted) {
        setState(() => _cancellingId = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _loadTickets,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'My Live Queue Pass',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      ListenableBuilder(
                        listenable: widget.streamController,
                        builder: (context, _) {
                          final live = widget.streamController.isConnected;
                          return StatusPill(
                            label: live ? 'Live Sync' : 'Reconnecting',
                            background: live
                                ? QueueColors.emeraldSoft
                                : QueueColors.amberSoft,
                            foreground: live
                                ? QueueColors.emerald
                                : QueueColors.amber,
                            icon: Icons.sensors_rounded,
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: _loadTickets,
                        icon: const Icon(Icons.refresh_rounded),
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
                      title: 'Could not load active tickets',
                      subtitle: _error!,
                      action: FilledButton(
                        onPressed: _loadTickets,
                        child: const Text('Retry'),
                      ),
                    )
                  else if (_tickets.isEmpty)
                    EmptyStateCard(
                      icon: Icons.confirmation_number_outlined,
                      title: 'No active queue tokens',
                      subtitle:
                          'Choose a campus department to generate a digital token and skip physical lines.',
                      action: FilledButton.icon(
                        onPressed: widget.onBrowseDepartments,
                        icon: const Icon(Icons.apartment_outlined),
                        label: const Text('Browse Departments'),
                      ),
                    )
                  else
                    for (final info in _tickets) ...[
                      _TicketPassCard(
                        info: info,
                        isCancelling: _cancellingId == info.ticket.id,
                        onCancel: () => _cancelTicket(info),
                      ),
                      const SizedBox(height: 16),
                    ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketPassCard extends StatelessWidget {
  final TicketPositionInfo info;
  final bool isCancelling;
  final VoidCallback onCancel;

  const _TicketPassCard({
    required this.info,
    required this.isCancelling,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final ticket = info.ticket;
    final isCalled = ticket.status == TicketStatus.called;
    final isServing = ticket.status == TicketStatus.serving;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.departmentName,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        info.departmentLocation,
                        style: const TextStyle(
                          fontSize: 13,
                          color: QueueColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                StatusPill.forTicketStatus(ticket.status),
              ],
            ),
            if (isCalled) ...[
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: QueueColors.amberSoft,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: QueueColors.amber),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.notifications_active_rounded,
                      color: QueueColors.amber,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Your token has been called! Please proceed to the service counter now.',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: QueueColors.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ] else if (info.isDepartmentPaused) ...[
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: QueueColors.amberSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  info.announcementBanner ??
                      'Queue is temporarily paused by staff. Your spot is preserved.',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: QueueColors.amber,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            LayoutBuilder(
              builder: (context, constraints) {
                final sideBySide = constraints.maxWidth >= 560;
                final tokenDetails = Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: QueueColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'DIGITAL TOKEN',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: QueueColors.inkMuted,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        ticket.ticketNumber,
                        style: monoTokenStyle(
                          fontSize: 44,
                          color: isServing
                              ? QueueColors.emerald
                              : (isCalled
                                    ? QueueColors.amber
                                    : QueueColors.primary),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _MetricTile(
                              label: 'People Ahead',
                              value: '${info.peopleAhead}',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _MetricTile(
                              label: 'Est. Wait',
                              value: '${info.estimatedWaitMinutes} min',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _MetricTile(
                        label: 'Currently Serving',
                        value: info.currentlyServingToken ?? 'Waiting to call',
                      ),
                      if (ticket.notes != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          'Note: ${ticket.notes}',
                          style: const TextStyle(
                            fontSize: 13,
                            color: QueueColors.inkMuted,
                          ),
                        ),
                      ],
                    ],
                  ),
                );

                final qrBlock = Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: QueueColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: QueueColors.border),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      QrImageView(
                        data: ticket.qrCodeData,
                        version: QrVersions.auto,
                        size: 160,
                        backgroundColor: Colors.white,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Show QR at desk',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: QueueColors.inkMuted,
                        ),
                      ),
                      const SizedBox(height: 6),
                      InkWell(
                        onTap: () async {
                          await Clipboard.setData(
                            ClipboardData(text: ticket.qrCodeData),
                          );
                          if (context.mounted) {
                            showQueueToast(
                              context,
                              'QR verification code copied',
                            );
                          }
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.copy_rounded, size: 13),
                              const SizedBox(width: 4),
                              Text(
                                'Copy QR Code',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );

                if (sideBySide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: tokenDetails),
                      const SizedBox(width: 16),
                      qrBlock,
                    ],
                  );
                }
                return Column(
                  children: [
                    tokenDetails,
                    const SizedBox(height: 14),
                    Center(child: qrBlock),
                  ],
                );
              },
            ),
            if (ticket.status == TicketStatus.waiting ||
                ticket.status == TicketStatus.called) ...[
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton.icon(
                  onPressed: isCancelling ? null : onCancel,
                  icon: isCancelling
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(
                          Icons.close_rounded,
                          color: QueueColors.danger,
                        ),
                  label: const Text(
                    'Cancel Token',
                    style: TextStyle(color: QueueColors.danger),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;

  const _MetricTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: QueueColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: QueueColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: QueueColors.inkMuted,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
