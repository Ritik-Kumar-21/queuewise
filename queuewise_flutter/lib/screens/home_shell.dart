// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:queuewise_client/queuewise_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../services/queue_stream_controller.dart';
import '../theme/queue_theme.dart';
import 'admin_screen.dart';
import 'appointments_screen.dart';
import 'lobby_board_screen.dart';
import 'profile_screen.dart';
import 'staff_dashboard_screen.dart';
import 'student_departments_screen.dart';
import 'student_history_screen.dart';
import 'student_ticket_screen.dart';

/// Main authenticated application shell with responsive navigation
/// (bottom bar on mobile, navigation rail on tablet/web) and live alerts.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final _streamController = QueueStreamController();
  CampusUser? _campusUser;
  bool _loadingProfile = true;
  String? _profileError;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _streamController.addListener(_handleLiveEvent);
    _loadProfile();
  }

  @override
  void dispose() {
    _streamController.removeListener(_handleLiveEvent);
    _streamController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    setState(() {
      _loadingProfile = true;
      _profileError = null;
    });
    try {
      final profile = await client.profile.getMyProfile();
      if (!mounted) return;
      setState(() {
        _campusUser = profile;
        _loadingProfile = false;
      });
      _streamController.start();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadingProfile = false;
        _profileError = formatQueueError(e);
      });
    }
  }

  Future<void> _handleLiveEvent() async {
    final event = _streamController.lastEvent;
    if (event == null || !mounted) return;
    if (event.eventType == QueueEventType.ticketCalled &&
        event.ticketId != null) {
      try {
        final active = await client.queue.getMyActiveTickets();
        final isMine = active.any((t) => t.ticket.id == event.ticketId);
        if (isMine && mounted) {
          showQueueToast(
            context,
            'Your turn! Token ${event.ticketNumber} has been called!',
          );
        }
      } catch (_) {}
    }
  }

  Future<void> _signOut() async {
    await client.auth.signOutDevice();
  }

  @override
  Widget build(BuildContext context) {
    if (_loadingProfile) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_profileError != null || _campusUser == null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: EmptyStateCard(
                icon: Icons.cloud_off_rounded,
                title: 'Could not connect to QueueWise',
                subtitle: _profileError ?? 'Unknown connection error.',
                action: Wrap(
                  spacing: 10,
                  children: [
                    OutlinedButton(
                      onPressed: _signOut,
                      child: const Text('Sign Out'),
                    ),
                    FilledButton(
                      onPressed: _loadProfile,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final user = _campusUser!;
    final isStaff = user.role == UserRole.staff || user.role == UserRole.admin;
    final isAdmin = user.role == UserRole.admin;

    final tabs = <_NavTab>[
      _NavTab(
        label: 'Desks',
        icon: Icons.apartment_outlined,
        selectedIcon: Icons.apartment_rounded,
        builder: () => StudentDepartmentsScreen(
          streamController: _streamController,
          onTicketCreated: () => setState(() => _selectedIndex = 1),
        ),
      ),
      _NavTab(
        label: 'My Ticket',
        icon: Icons.confirmation_number_outlined,
        selectedIcon: Icons.confirmation_number_rounded,
        builder: () => StudentTicketScreen(
          streamController: _streamController,
          onBrowseDepartments: () => setState(() => _selectedIndex = 0),
        ),
      ),
      _NavTab(
        label: 'Book Slot',
        icon: Icons.event_available_outlined,
        selectedIcon: Icons.event_available_rounded,
        builder: () => AppointmentsScreen(
          streamController: _streamController,
          onCheckedInToTicket: () => setState(() => _selectedIndex = 1),
        ),
      ),
      _NavTab(
        label: 'History',
        icon: Icons.history_rounded,
        selectedIcon: Icons.history_rounded,
        builder: () => StudentHistoryScreen(
          streamController: _streamController,
        ),
      ),
      if (isStaff)
        _NavTab(
          label: 'Staff Desk',
          icon: Icons.support_agent_outlined,
          selectedIcon: Icons.support_agent_rounded,
          builder: () => StaffDashboardScreen(
            streamController: _streamController,
          ),
        ),
      if (isAdmin)
        _NavTab(
          label: 'Admin',
          icon: Icons.analytics_outlined,
          selectedIcon: Icons.analytics_rounded,
          builder: () => AdminScreen(
            streamController: _streamController,
          ),
        ),
      _NavTab(
        label: 'Profile',
        icon: Icons.person_outline_rounded,
        selectedIcon: Icons.person_rounded,
        builder: () => ProfileScreen(
          campusUser: user,
          onProfileUpdated: (updated) => setState(() => _campusUser = updated),
          onSignOut: _signOut,
        ),
      ),
    ];

    final currentIndex = _selectedIndex.clamp(0, tabs.length - 1);
    final isWide = MediaQuery.sizeOf(context).width >= 760;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: QueueColors.primarySoft,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.confirmation_number_outlined,
                color: QueueColors.primary,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            const Text('QueueWise'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Public Lobby Display Board',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LobbyBoardScreen(),
                ),
              );
            },
            icon: const Icon(Icons.tv_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                StatusPill(
                  label: user.role.name.toUpperCase(),
                  background: user.role == UserRole.admin
                      ? QueueColors.amberSoft
                      : (user.role == UserRole.staff
                            ? QueueColors.emeraldSoft
                            : QueueColors.primarySoft),
                  foreground: user.role == UserRole.admin
                      ? QueueColors.amber
                      : (user.role == UserRole.staff
                            ? QueueColors.emerald
                            : QueueColors.primary),
                ),
                const SizedBox(width: 8),
                if (isWide)
                  Text(
                    user.fullName,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: QueueColors.inkMuted,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: currentIndex,
                  onDestinationSelected: (i) =>
                      setState(() => _selectedIndex = i),
                  labelType: NavigationRailLabelType.all,
                  backgroundColor: QueueColors.surface,
                  destinations: [
                    for (final t in tabs)
                      NavigationRailDestination(
                        icon: Icon(t.icon),
                        selectedIcon: Icon(t.selectedIcon),
                        label: Text(t.label),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1, color: QueueColors.border),
                Expanded(child: tabs[currentIndex].builder()),
              ],
            )
          : tabs[currentIndex].builder(),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: currentIndex,
              labelBehavior: tabs.length > 5
                  ? NavigationDestinationLabelBehavior.onlyShowSelected
                  : NavigationDestinationLabelBehavior.alwaysShow,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              destinations: [
                for (final t in tabs)
                  NavigationDestination(
                    icon: Icon(t.icon),
                    selectedIcon: Icon(t.selectedIcon),
                    label: t.label,
                  ),
              ],
            ),
    );
  }
}

class _NavTab {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Widget Function() builder;

  const _NavTab({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.builder,
  });
}
