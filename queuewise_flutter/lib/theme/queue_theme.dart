// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:queuewise_client/queuewise_client.dart';

/// Shared QueueWise color tokens and Material 3 theme builder.
class QueueColors {
  static const canvas = Color(0xFFF7F8FA);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFF1F5F9);
  static const border = Color(0xFFE2E8F0);
  static const ink = Color(0xFF0F172A);
  static const inkMuted = Color(0xFF475569);
  static const primary = Color(0xFF1E40AF);
  static const primarySoft = Color(0xFFDBEAFE);
  static const emerald = Color(0xFF059669);
  static const emeraldSoft = Color(0xFFD1FAE5);
  static const amber = Color(0xFFD97706);
  static const amberSoft = Color(0xFFFEF3C7);
  static const danger = Color(0xFFDC2626);
  static const dangerSoft = Color(0xFFFEE2E2);
}

ThemeData buildQueueWiseTheme() {
  final baseText = GoogleFonts.plusJakartaSansTextTheme();
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: QueueColors.canvas,
    colorScheme: ColorScheme.fromSeed(
      seedColor: QueueColors.primary,
      primary: QueueColors.primary,
      surface: QueueColors.surface,
      error: QueueColors.danger,
      brightness: Brightness.light,
    ),
    textTheme: baseText.apply(
      bodyColor: QueueColors.ink,
      displayColor: QueueColors.ink,
    ),
    cardTheme: CardThemeData(
      color: QueueColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: QueueColors.border),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: QueueColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: QueueColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: QueueColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: QueueColors.primary, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: QueueColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: QueueColors.ink,
        side: const BorderSide(color: QueueColors.border),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: QueueColors.surface,
      foregroundColor: QueueColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.plusJakartaSans(
        color: QueueColors.ink,
        fontWeight: FontWeight.w700,
        fontSize: 19,
      ),
      shape: const Border(
        bottom: BorderSide(color: QueueColors.border),
      ),
    ),
  );
}

TextStyle monoTokenStyle({
  double fontSize = 36,
  Color color = QueueColors.ink,
}) {
  return GoogleFonts.jetBrainsMono(
    fontSize: fontSize,
    fontWeight: FontWeight.w700,
    color: color,
    letterSpacing: -0.5,
  );
}

IconData iconForDepartment(String iconName) {
  return switch (iconName) {
    'local_library' => Icons.local_library_outlined,
    'admin_panel_settings' => Icons.admin_panel_settings_outlined,
    'account_balance' => Icons.account_balance_outlined,
    'work' => Icons.work_outline,
    'computer' => Icons.computer_outlined,
    'science' => Icons.science_outlined,
    _ => Icons.apartment_outlined,
  };
}

String formatQueueError(Object error) {
  if (error is QueueException) {
    return error.message;
  }
  final raw = error.toString();
  if (raw.startsWith('Exception: ')) {
    return raw.substring(11);
  }
  return raw;
}

class StatusPill extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;

  const StatusPill({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
  });

  factory StatusPill.forTicketStatus(TicketStatus status) {
    return switch (status) {
      TicketStatus.waiting => const StatusPill(
        label: 'Waiting',
        background: QueueColors.primarySoft,
        foreground: QueueColors.primary,
        icon: Icons.hourglass_top_rounded,
      ),
      TicketStatus.called => const StatusPill(
        label: 'Called — Proceed Now',
        background: QueueColors.amberSoft,
        foreground: QueueColors.amber,
        icon: Icons.notifications_active_outlined,
      ),
      TicketStatus.serving => const StatusPill(
        label: 'Now Serving',
        background: QueueColors.emeraldSoft,
        foreground: QueueColors.emerald,
        icon: Icons.check_circle_outline,
      ),
      TicketStatus.completed => const StatusPill(
        label: 'Completed',
        background: QueueColors.surfaceMuted,
        foreground: QueueColors.inkMuted,
        icon: Icons.task_alt_rounded,
      ),
      TicketStatus.skipped => const StatusPill(
        label: 'Skipped',
        background: QueueColors.dangerSoft,
        foreground: QueueColors.danger,
        icon: Icons.fast_forward_rounded,
      ),
      TicketStatus.cancelled => const StatusPill(
        label: 'Cancelled',
        background: QueueColors.surfaceMuted,
        foreground: QueueColors.inkMuted,
        icon: Icons.cancel_outlined,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              color: foreground,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class KpiCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color accent;

  const KpiCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.accent = QueueColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 18, color: accent),
                ),
                const Spacer(),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: QueueColors.ink,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: QueueColors.inkMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyStateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? action;

  const EmptyStateCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: QueueColors.surfaceMuted,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 30, color: QueueColors.inkMuted),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 13,
                color: QueueColors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[
              const SizedBox(height: 18),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

void showQueueToast(
  BuildContext context,
  String message, {
  bool isError = false,
}) {
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError ? QueueColors.danger : QueueColors.ink,
      ),
    );
}
