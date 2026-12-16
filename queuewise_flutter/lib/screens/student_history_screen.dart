// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:queuewise_client/queuewise_client.dart';

import '../client.dart';
import '../services/queue_stream_controller.dart';
import '../theme/queue_theme.dart';

/// Displays past and active tickets for the signed-in student, with
/// interactive 1-5 star feedback submission for completed visits.
class StudentHistoryScreen extends StatefulWidget {
  final QueueStreamController streamController;

  const StudentHistoryScreen({
    super.key,
    required this.streamController,
  });

  @override
  State<StudentHistoryScreen> createState() => _StudentHistoryScreenState();
}

class _StudentHistoryScreenState extends State<StudentHistoryScreen> {
  List<TicketPositionInfo> _history = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.streamController.addListener(_onQueueEvent);
    _loadHistory();
  }

  @override
  void dispose() {
    widget.streamController.removeListener(_onQueueEvent);
    super.dispose();
  }

  void _onQueueEvent() {
    _loadHistory(silent: true);
  }

  Future<void> _loadHistory({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final list = await client.queue.getHistory();
      if (!mounted) return;
      setState(() {
        _history = list;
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

  Future<void> _openFeedbackDialog(TicketPositionInfo info) async {
    int selectedRating = 5;
    final commentController = TextEditingController();

    final submitted = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Rate ${info.departmentName}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Token ${info.ticket.ticketNumber}',
                style: const TextStyle(
                  fontSize: 13,
                  color: QueueColors.inkMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  final star = index + 1;
                  return IconButton(
                    onPressed: () =>
                        setDialogState(() => selectedRating = star),
                    icon: Icon(
                      star <= selectedRating
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: QueueColors.amber,
                      size: 32,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: commentController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Feedback (optional)',
                  hintText: 'How was your service experience?',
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
              child: const Text('Submit Feedback'),
            ),
          ],
        ),
      ),
    );

    if (submitted != true || !mounted) return;

    try {
      await client.queue.submitFeedback(
        ticketId: info.ticket.id!,
        rating: selectedRating,
        comment: commentController.text,
      );
      if (!mounted) return;
      showQueueToast(context, 'Thank you for your feedback!');
      await _loadHistory(silent: true);
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _loadHistory,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 840),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Ticket History',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: _loadHistory,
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
                      title: 'Could not load history',
                      subtitle: _error!,
                      action: FilledButton(
                        onPressed: _loadHistory,
                        child: const Text('Retry'),
                      ),
                    )
                  else if (_history.isEmpty)
                    const EmptyStateCard(
                      icon: Icons.history_rounded,
                      title: 'No queue history yet',
                      subtitle:
                          'Tokens you generate across campus departments will appear here.',
                    )
                  else
                    for (final info in _history) ...[
                      Card(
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
                                  color: QueueColors.surfaceMuted,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  info.ticket.ticketNumber,
                                  style: monoTokenStyle(fontSize: 20),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      info.departmentName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      _formatDateTime(info.ticket.createdAt),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: QueueColors.inkMuted,
                                      ),
                                    ),
                                    if (info.ticket.notes != null) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        info.ticket.notes!,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: QueueColors.inkMuted,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  StatusPill.forTicketStatus(
                                    info.ticket.status,
                                  ),
                                  if (info.ticket.status ==
                                          TicketStatus.completed &&
                                      !info.hasFeedback) ...[
                                    const SizedBox(height: 8),
                                    TextButton.icon(
                                      onPressed: () =>
                                          _openFeedbackDialog(info),
                                      icon: const Icon(
                                        Icons.star_outline_rounded,
                                        size: 16,
                                      ),
                                      label: const Text('Rate Visit'),
                                    ),
                                  ] else if (info.hasFeedback) ...[
                                    const SizedBox(height: 6),
                                    const Text(
                                      'Feedback sent',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: QueueColors.emerald,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dt) {
    final local = dt.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '${local.year}-${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')} • $hh:$mm';
  }
}
