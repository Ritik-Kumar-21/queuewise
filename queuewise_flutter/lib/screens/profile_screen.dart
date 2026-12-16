// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:queuewise_client/queuewise_client.dart';

import '../client.dart';
import '../theme/queue_theme.dart';

/// User profile editor and sign-out screen.
class ProfileScreen extends StatefulWidget {
  final CampusUser campusUser;
  final ValueChanged<CampusUser> onProfileUpdated;
  final Future<void> Function() onSignOut;

  const ProfileScreen({
    super.key,
    required this.campusUser,
    required this.onProfileUpdated,
    required this.onSignOut,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _campusIdController;
  String? _email;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.campusUser.fullName);
    _campusIdController = TextEditingController(
      text: widget.campusUser.campusId,
    );
    _loadEmail();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _campusIdController.dispose();
    super.dispose();
  }

  Future<void> _loadEmail() async {
    try {
      final profile = await client.modules.serverpod_auth_core.userProfileInfo
          .get();
      if (!mounted) return;
      setState(() => _email = profile.email);
    } catch (_) {}
  }

  Future<void> _saveProfile() async {
    setState(() => _saving = true);
    try {
      final updated = await client.profile.updateMyProfile(
        fullName: _nameController.text,
        campusId: _campusIdController.text,
      );
      if (!mounted) return;
      widget.onProfileUpdated(updated);
      showQueueToast(context, 'Profile updated.');
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final role = widget.campusUser.role;
    final roleLabel = switch (role) {
      UserRole.admin => 'Administrator',
      UserRole.staff => 'Department Staff',
      UserRole.student => 'Student',
    };

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'My Campus Profile',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 26,
                              backgroundColor: QueueColors.primarySoft,
                              child: Text(
                                widget.campusUser.fullName.isNotEmpty
                                    ? widget.campusUser.fullName[0]
                                          .toUpperCase()
                                    : 'Q',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: QueueColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.campusUser.fullName,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  if (_email != null)
                                    Text(
                                      _email!,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: QueueColors.inkMuted,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            StatusPill(
                              label: roleLabel,
                              background: role == UserRole.admin
                                  ? QueueColors.amberSoft
                                  : (role == UserRole.staff
                                        ? QueueColors.emeraldSoft
                                        : QueueColors.primarySoft),
                              foreground: role == UserRole.admin
                                  ? QueueColors.amber
                                  : (role == UserRole.staff
                                        ? QueueColors.emerald
                                        : QueueColors.primary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: 'Full Name',
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _campusIdController,
                          decoration: const InputDecoration(
                            labelText: 'Campus / Roll / Staff ID',
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            OutlinedButton.icon(
                              onPressed: widget.onSignOut,
                              icon: const Icon(
                                Icons.logout_rounded,
                                color: QueueColors.danger,
                              ),
                              label: const Text(
                                'Sign Out',
                                style: TextStyle(color: QueueColors.danger),
                              ),
                            ),
                            FilledButton.icon(
                              onPressed: _saving ? null : _saveProfile,
                              icon: const Icon(Icons.save_outlined),
                              label: Text(
                                _saving ? 'Saving...' : 'Save Changes',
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
          ),
        ),
      ],
    );
  }
}
