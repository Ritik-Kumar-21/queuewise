// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/queue_theme.dart';
import 'lobby_board_screen.dart';

/// Authentication gate showing QueueWise branding, Serverpod's [SignInWidget],
/// and copyable demo account credentials for Student, Staff, and Admin roles.
class AuthGateScreen extends StatelessWidget {
  const AuthGateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 880;

    final brandPanel = Container(
      padding: EdgeInsets.all(isWide ? 40 : 24),
      decoration: BoxDecoration(
        color: QueueColors.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.confirmation_number_outlined,
                  color: Colors.white,
                  size: 26,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'QueueWise',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Skip the waiting.\nKnow your place.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              height: 1.15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Digital tokens, live Serverpod queue tracking, and staff service desks for every campus department.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.88),
              fontSize: 15,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 24),
          const _FeatureBullet(
            icon: Icons.bolt_rounded,
            text: 'Real-time queue position & turn alerts',
          ),
          const SizedBox(height: 10),
          const _FeatureBullet(
            icon: Icons.qr_code_2_rounded,
            text: 'Verifiable QR pass for instant desk check-in',
          ),
          const SizedBox(height: 10),
          const _FeatureBullet(
            icon: Icons.analytics_outlined,
            text: 'Live staff controls & department wait analytics',
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white.withValues(alpha: 0.45)),
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LobbyBoardScreen(),
                ),
              );
            },
            icon: const Icon(Icons.tv_rounded, size: 18),
            label: const Text('Open Public Lobby Display'),
          ),
        ],
      ),
    );

    final authPanel = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 440),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SignInWidget(
                client: client,
                onAuthenticated: () {
                  showQueueToast(context, 'Signed in to QueueWise.');
                },
                onError: (error) {
                  showQueueToast(
                    context,
                    'Authentication failed: $error',
                    isError: true,
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: QueueColors.surfaceMuted,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.key_outlined,
                        size: 16,
                        color: QueueColors.primary,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Demo Accounts (Password: Password123!)',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _CopyCredChip(
                        label: 'Student',
                        email: 'student@campus.edu',
                        onCopy: () => _copyCreds(context, 'student@campus.edu'),
                      ),
                      _CopyCredChip(
                        label: 'Staff',
                        email: 'staff@campus.edu',
                        onCopy: () => _copyCreds(context, 'staff@campus.edu'),
                      ),
                      _CopyCredChip(
                        label: 'Admin',
                        email: 'admin@campus.edu',
                        onCopy: () => _copyCreds(context, 'admin@campus.edu'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _copyCreds(
                          context,
                          'Password123!',
                          isPassword: true,
                        ),
                        icon: const Icon(Icons.copy_rounded, size: 14),
                        label: const Text(
                          'Copy Password',
                          style: TextStyle(fontSize: 12),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: brandPanel),
                        const SizedBox(width: 28),
                        authPanel,
                      ],
                    )
                  : Column(
                      children: [
                        brandPanel,
                        const SizedBox(height: 20),
                        authPanel,
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _copyCreds(
    BuildContext context,
    String text, {
    bool isPassword = false,
  }) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    showQueueToast(
      context,
      isPassword ? 'Password copied to clipboard' : 'Copied $text',
    );
  }
}

class _FeatureBullet extends StatelessWidget {
  final IconData icon;
  final String text;

  const _FeatureBullet({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _CopyCredChip extends StatelessWidget {
  final String label;
  final String email;
  final VoidCallback onCopy;

  const _CopyCredChip({
    required this.label,
    required this.email,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: const Icon(Icons.copy_rounded, size: 14),
      label: Text('$label: $email', style: const TextStyle(fontSize: 12)),
      onPressed: onCopy,
      backgroundColor: QueueColors.surface,
      side: const BorderSide(color: QueueColors.border),
    );
  }
}
