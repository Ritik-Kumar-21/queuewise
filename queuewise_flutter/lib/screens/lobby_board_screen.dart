import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:queuewise_client/queuewise_client.dart';

import '../client.dart';
import '../theme/queue_theme.dart';

/// Public campus display board showing live "Now Serving" and "Called" tokens
/// across all active departments. Updates automatically via Serverpod streaming.
class LobbyBoardScreen extends StatefulWidget {
  const LobbyBoardScreen({super.key});

  @override
  State<LobbyBoardScreen> createState() => _LobbyBoardScreenState();
}

class _LobbyBoardScreenState extends State<LobbyBoardScreen> {
  List<LobbyBoardItem> _items = [];
  StreamSubscription<QueueUpdateEvent>? _sub;
  bool _loading = true;
  bool _streamConnected = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadBoard();
    _connectStream();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  void _connectStream() {
    _sub?.cancel();
    try {
      final stream = client.department.watchLobbyUpdates();
      setState(() => _streamConnected = true);
      _sub = stream.listen(
        (_) => _loadBoard(silent: true),
        onError: (_) {
          if (mounted) setState(() => _streamConnected = false);
        },
        onDone: () {
          if (mounted) setState(() => _streamConnected = false);
        },
      );
    } catch (_) {
      if (mounted) setState(() => _streamConnected = false);
    }
  }

  Future<void> _loadBoard({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final list = await client.department.getLobbyBoard();
      if (!mounted) return;
      setState(() {
        _items = list;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: QueueColors.ink,
      appBar: AppBar(
        backgroundColor: const Color(0xFF111C38),
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.tv_rounded, color: Color(0xFF93C5FD)),
            SizedBox(width: 10),
            Text(
              'QueueWise — Live Campus Display',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: StatusPill(
              label: _streamConnected ? 'LIVE' : 'OFFLINE',
              background: _streamConnected
                  ? QueueColors.emeraldSoft
                  : QueueColors.amberSoft,
              foreground: _streamConnected
                  ? QueueColors.emerald
                  : QueueColors.amber,
              icon: Icons.sensors_rounded,
            ),
          ),
          IconButton(
            onPressed: _loadBoard,
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Colors.white),
            )
          : _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _error!,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadBoard,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1180),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final cols = constraints.maxWidth >= 920
                              ? 3
                              : (constraints.maxWidth >= 580 ? 2 : 1);
                          const spacing = 16.0;
                          final cardWidth =
                              (constraints.maxWidth - spacing * (cols - 1)) /
                              cols;

                          return Wrap(
                            spacing: spacing,
                            runSpacing: spacing,
                            children: _items.map((item) {
                              return SizedBox(
                                width: cardWidth,
                                child: _LobbyCard(item: item),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _LobbyCard extends StatelessWidget {
  final LobbyBoardItem item;

  const _LobbyCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final dept = item.department;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF172342),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF283A66)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                iconForDepartment(dept.iconName),
                color: const Color(0xFF93C5FD),
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  dept.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (dept.isPaused)
                const StatusPill(
                  label: 'PAUSED',
                  background: QueueColors.amberSoft,
                  foreground: QueueColors.amber,
                ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF0B1328),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NOW SERVING',
                  style: TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.currentlyServingToken ?? '—',
                  style: monoTokenStyle(
                    fontSize: 38,
                    color: item.currentlyServingToken != null
                        ? const Color(0xFF34D399)
                        : const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Waiting: ${item.waitingCount}',
                style: const TextStyle(
                  color: Color(0xFFCBD5E1),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Est. Wait: ${item.estimatedWaitMinutes}m',
                style: const TextStyle(
                  color: Color(0xFFCBD5E1),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (item.calledTokens.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Text(
              'CALLED — PROCEED TO DESK',
              style: TextStyle(
                color: Color(0xFFFBBF24),
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: item.calledTokens
                  .map(
                    (tok) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: QueueColors.amberSoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        tok,
                        style: monoTokenStyle(
                          fontSize: 15,
                          color: QueueColors.amber,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
