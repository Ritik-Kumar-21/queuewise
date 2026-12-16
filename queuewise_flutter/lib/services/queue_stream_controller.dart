import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:queuewise_client/queuewise_client.dart';

import '../client.dart';

/// Maintains a resilient Serverpod real-time stream subscription to queue
/// updates and notifies listeners whenever any queue event arrives.
class QueueStreamController extends ChangeNotifier {
  StreamSubscription<QueueUpdateEvent>? _subscription;
  Timer? _reconnectTimer;
  bool _disposed = false;
  bool _connected = false;
  QueueUpdateEvent? _lastEvent;

  bool get isConnected => _connected;
  QueueUpdateEvent? get lastEvent => _lastEvent;

  void start() {
    if (_disposed) return;
    _connect();
  }

  void _connect() {
    _subscription?.cancel();
    _reconnectTimer?.cancel();

    try {
      final stream = client.queue.watchUpdates();
      _connected = true;
      notifyListeners();

      _subscription = stream.listen(
        (event) {
          _connected = true;
          _lastEvent = event;
          notifyListeners();
        },
        onError: (_) {
          _connected = false;
          notifyListeners();
          _scheduleReconnect();
        },
        onDone: () {
          _connected = false;
          notifyListeners();
          _scheduleReconnect();
        },
      );
    } catch (_) {
      _connected = false;
      notifyListeners();
      _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    if (_disposed) return;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 3), _connect);
  }

  @override
  void dispose() {
    _disposed = true;
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    super.dispose();
  }
}
