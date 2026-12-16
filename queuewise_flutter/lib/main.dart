// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'screens/auth_gate_screen.dart';
import 'screens/home_shell.dart';
import 'theme/queue_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const QueueWiseApp());
}

class QueueWiseApp extends StatelessWidget {
  const QueueWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QueueWise — Smart Campus Queue Management',
      debugShowCheckedModeBanner: false,
      theme: buildQueueWiseTheme(),
      home: const _AuthRouter(),
    );
  }
}

class _AuthRouter extends StatefulWidget {
  const _AuthRouter();

  @override
  State<_AuthRouter> createState() => _AuthRouterState();
}

class _AuthRouterState extends State<_AuthRouter> {
  bool _isSignedIn = false;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_onAuthChanged);
    _isSignedIn = client.auth.isAuthenticated;
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    super.dispose();
  }

  void _onAuthChanged() {
    final authed = client.auth.isAuthenticated;
    if (authed != _isSignedIn) {
      setState(() => _isSignedIn = authed);
    }
  }

  @override
  Widget build(BuildContext context) {
    return _isSignedIn ? const HomeShell() : const AuthGateScreen();
  }
}
