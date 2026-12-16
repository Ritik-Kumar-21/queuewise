// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:queuewise_client/queuewise_client.dart';

import '../client.dart';
import '../services/queue_stream_controller.dart';
import '../theme/queue_theme.dart';

/// Admin panel with live campus analytics, department management, and
/// staff/role assignment controls.
class AdminScreen extends StatefulWidget {
  final QueueStreamController streamController;

  const AdminScreen({
    super.key,
    required this.streamController,
  });

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  int _subTab = 0;
  AnalyticsOverview? _analytics;
  List<DepartmentSummary> _departments = [];
  List<UserSummary> _users = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.streamController.addListener(_onQueueEvent);
    _loadAll();
  }

  @override
  void dispose() {
    widget.streamController.removeListener(_onQueueEvent);
    super.dispose();
  }

  void _onQueueEvent() {
    _loadAll(silent: true);
  }

  Future<void> _loadAll({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final results = await Future.wait([
        client.admin.getAnalytics(),
        client.department.getSummaryList(),
        client.admin.listUsers(),
      ]);
      if (!mounted) return;
      setState(() {
        _analytics = results[0] as AnalyticsOverview;
        _departments = results[1] as List<DepartmentSummary>;
        _users = results[2] as List<UserSummary>;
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

  Future<void> _openCreateDepartmentDialog() async {
    final nameCtrl = TextEditingController();
    final codeCtrl = TextEditingController();
    final locationCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final avgMinCtrl = TextEditingController(text: '5');
    final maxSizeCtrl = TextEditingController(text: '100');

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Create Campus Department'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Department Name',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: codeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Token Prefix Code (e.g. L, H, R)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: locationCtrl,
                  decoration: const InputDecoration(labelText: 'Location'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: avgMinCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Avg Service (min)',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: maxSizeCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Max Queue Size',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Create'),
          ),
        ],
      ),
    );

    if (created != true || !mounted) return;
    try {
      await client.admin.createDepartment(
        name: nameCtrl.text,
        code: codeCtrl.text,
        description: descCtrl.text,
        location: locationCtrl.text,
        iconName: 'business',
        avgServiceMinutes: int.tryParse(avgMinCtrl.text) ?? 5,
        maxQueueSize: int.tryParse(maxSizeCtrl.text) ?? 100,
      );
      if (!mounted) return;
      showQueueToast(context, 'Department created.');
      await _loadAll(silent: true);
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    }
  }

  Future<void> _openEditDepartmentDialog(DepartmentSummary summary) async {
    final dept = summary.department;
    final nameCtrl = TextEditingController(text: dept.name);
    final locationCtrl = TextEditingController(text: dept.location);
    final avgMinCtrl = TextEditingController(text: '${dept.avgServiceMinutes}');
    final maxSizeCtrl = TextEditingController(
      text: '${summary.settings?.maxQueueSize ?? 100}',
    );
    bool allowNewTokens = summary.settings?.allowNewTokens ?? true;
    bool isActive = dept.isActive;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Edit ${dept.name}'),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Name'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: locationCtrl,
                    decoration: const InputDecoration(labelText: 'Location'),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: avgMinCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Avg Service (min)',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: maxSizeCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Max Queue Size',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Allow New Tokens'),
                    value: allowNewTokens,
                    onChanged: (v) => setDialogState(() => allowNewTokens = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Department Active'),
                    value: isActive,
                    onChanged: (v) => setDialogState(() => isActive = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (saved != true || !mounted) return;
    try {
      await client.admin.updateDepartment(
        departmentId: dept.id!,
        name: nameCtrl.text,
        location: locationCtrl.text,
        avgServiceMinutes: int.tryParse(avgMinCtrl.text),
        maxQueueSize: int.tryParse(maxSizeCtrl.text),
        allowNewTokens: allowNewTokens,
        isActive: isActive,
      );
      if (!mounted) return;
      showQueueToast(context, 'Department updated.');
      await _loadAll(silent: true);
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    }
  }

  Future<void> _openRoleDialog(UserSummary summary) async {
    UserRole selectedRole = summary.campusUser.role;
    int? selectedDeptId =
        summary.campusUser.assignedDepartmentId ??
        (_departments.isNotEmpty ? _departments.first.department.id : null);

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Manage ${summary.campusUser.fullName}'),
          content: SizedBox(
            width: 380,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<UserRole>(
                  initialValue: selectedRole,
                  decoration: const InputDecoration(labelText: 'Role'),
                  items: UserRole.values
                      .map(
                        (r) => DropdownMenuItem(
                          value: r,
                          child: Text(r.name.toUpperCase()),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => selectedRole = v);
                  },
                ),
                if (selectedRole == UserRole.staff &&
                    _departments.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: selectedDeptId,
                    decoration: const InputDecoration(
                      labelText: 'Assigned Department',
                    ),
                    items: _departments
                        .map(
                          (d) => DropdownMenuItem(
                            value: d.department.id,
                            child: Text(d.department.name),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setDialogState(() => selectedDeptId = v),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Update Role'),
            ),
          ],
        ),
      ),
    );

    if (saved != true || !mounted) return;
    try {
      await client.admin.assignStaffRole(
        authUserId: summary.campusUser.authUserId,
        role: selectedRole,
        departmentId: selectedRole == UserRole.staff ? selectedDeptId : null,
      );
      if (!mounted) return;
      showQueueToast(context, 'Role updated.');
      await _loadAll(silent: true);
    } catch (e) {
      if (!mounted) return;
      showQueueToast(context, formatQueueError(e), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _loadAll,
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
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text(
                        'Campus Admin & Analytics',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SegmentedButton<int>(
                        segments: const [
                          ButtonSegment(
                            value: 0,
                            label: Text('Analytics'),
                            icon: Icon(Icons.bar_chart_rounded),
                          ),
                          ButtonSegment(
                            value: 1,
                            label: Text('Departments'),
                            icon: Icon(Icons.apartment_outlined),
                          ),
                          ButtonSegment(
                            value: 2,
                            label: Text('Users'),
                            icon: Icon(Icons.people_outline_rounded),
                          ),
                        ],
                        selected: {_subTab},
                        onSelectionChanged: (s) =>
                            setState(() => _subTab = s.first),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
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
                      title: 'Admin data unavailable',
                      subtitle: _error!,
                      action: FilledButton(
                        onPressed: _loadAll,
                        child: const Text('Retry'),
                      ),
                    )
                  else if (_subTab == 0)
                    _buildAnalyticsTab()
                  else if (_subTab == 1)
                    _buildDepartmentsTab()
                  else
                    _buildUsersTab(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsTab() {
    final a = _analytics;
    if (a == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 900 ? 5 : 2;
            const spacing = 12.0;
            final width = (constraints.maxWidth - spacing * (cols - 1)) / cols;
            final kpis = [
              KpiCard(
                label: 'Tokens Today',
                value: '${a.totalTicketsToday}',
                icon: Icons.confirmation_number_outlined,
                accent: QueueColors.primary,
              ),
              KpiCard(
                label: 'Waiting Now',
                value: '${a.activeWaitingNow}',
                icon: Icons.hourglass_top_rounded,
                accent: QueueColors.amber,
              ),
              KpiCard(
                label: 'Completed Today',
                value: '${a.completedToday}',
                icon: Icons.task_alt_rounded,
                accent: QueueColors.emerald,
              ),
              KpiCard(
                label: 'Avg Wait (min)',
                value: a.avgWaitMinutes.toStringAsFixed(1),
                icon: Icons.schedule_rounded,
                accent: QueueColors.inkMuted,
              ),
              KpiCard(
                label: 'Avg Rating',
                value: a.overallAvgRating == 0
                    ? '—'
                    : a.overallAvgRating.toStringAsFixed(1),
                icon: Icons.star_rounded,
                accent: QueueColors.amber,
              ),
            ];
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: kpis
                  .map((k) => SizedBox(width: width, child: k))
                  .toList(),
            );
          },
        ),
        const SizedBox(height: 18),
        const Text(
          'Department Performance Today',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        for (final dept in a.departments) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      StatusPill(
                        label: dept.departmentCode,
                        background: QueueColors.primarySoft,
                        foreground: QueueColors.primary,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          dept.departmentName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      if (dept.feedbackCount > 0)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: QueueColors.amber,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              '${dept.avgRating.toStringAsFixed(1)} (${dept.feedbackCount})',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      minHeight: 8,
                      value: dept.totalToday == 0
                          ? 0
                          : dept.completedToday / dept.totalToday,
                      backgroundColor: QueueColors.surfaceMuted,
                      color: QueueColors.emerald,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 16,
                    runSpacing: 6,
                    children: [
                      Text('Total: ${dept.totalToday}'),
                      Text('Waiting: ${dept.waitingNow}'),
                      Text('Completed: ${dept.completedToday}'),
                      Text('Skipped: ${dept.skippedToday}'),
                      Text(
                        'Avg Wait: ${dept.avgWaitMinutes.toStringAsFixed(1)} min',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  Widget _buildDepartmentsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Departments & Queue Settings',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            FilledButton.icon(
              onPressed: _openCreateDepartmentDialog,
              icon: const Icon(Icons.add_rounded),
              label: const Text('New Department'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final summary in _departments) ...[
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: QueueColors.primarySoft,
                child: Icon(
                  iconForDepartment(summary.department.iconName),
                  color: QueueColors.primary,
                ),
              ),
              title: Text(
                '${summary.department.code} • ${summary.department.name}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                '${summary.department.location} • Avg ${summary.department.avgServiceMinutes}m • Max ${summary.settings?.maxQueueSize ?? 100}',
              ),
              trailing: OutlinedButton(
                onPressed: () => _openEditDepartmentDialog(summary),
                child: const Text('Configure'),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  Widget _buildUsersTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Campus Users & Staff Assignments',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        for (final u in _users) ...[
          Card(
            child: ListTile(
              title: Text(
                u.campusUser.fullName,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                '${u.email ?? 'No email'} • ID: ${u.campusUser.campusId}',
              ),
              trailing: Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  StatusPill(
                    label: u.campusUser.role.name.toUpperCase(),
                    background: u.campusUser.role == UserRole.admin
                        ? QueueColors.amberSoft
                        : (u.campusUser.role == UserRole.staff
                              ? QueueColors.emeraldSoft
                              : QueueColors.primarySoft),
                    foreground: u.campusUser.role == UserRole.admin
                        ? QueueColors.amber
                        : (u.campusUser.role == UserRole.staff
                              ? QueueColors.emerald
                              : QueueColors.primary),
                  ),
                  OutlinedButton(
                    onPressed: () => _openRoleDialog(u),
                    child: const Text('Role'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
