import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../services/queue_helpers.dart';

/// Admin-only endpoint for department management, staff assignment, and analytics.
class AdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates a new campus department and its default [QueueSettings].
  Future<Department> createDepartment(
    Session session, {
    required String name,
    required String code,
    required String description,
    required String location,
    String iconName = 'business',
    int avgServiceMinutes = 5,
    int maxQueueSize = 100,
  }) async {
    await requireAdmin(session);

    final cleanName = name.trim();
    final cleanCode = code.trim().toUpperCase();
    if (cleanName.isEmpty || cleanCode.isEmpty) {
      throw QueueException(
        message: 'Department name and code are required.',
        code: 'invalid_department',
      );
    }

    final existing = await Department.db.findFirstRow(
      session,
      where: (t) => t.code.equals(cleanCode),
    );
    if (existing != null) {
      throw QueueException(
        message: 'Department code "$cleanCode" already exists.',
        code: 'duplicate_department_code',
      );
    }

    final dept = await Department.db.insertRow(
      session,
      Department(
        name: cleanName,
        code: cleanCode,
        description: description.trim(),
        location: location.trim(),
        iconName: iconName.trim().isEmpty ? 'business' : iconName.trim(),
        avgServiceMinutes: avgServiceMinutes < 1 ? 1 : avgServiceMinutes,
      ),
    );

    await QueueSettings.db.insertRow(
      session,
      QueueSettings(
        departmentId: dept.id!,
        maxQueueSize: maxQueueSize < 1 ? 1 : maxQueueSize,
      ),
    );

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.departmentUpdated,
      departmentId: dept.id!,
      message: 'Department ${dept.name} created.',
    );

    return dept;
  }

  /// Updates an existing department and its [QueueSettings].
  Future<Department> updateDepartment(
    Session session, {
    required int departmentId,
    String? name,
    String? description,
    String? location,
    String? iconName,
    int? avgServiceMinutes,
    bool? isActive,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    String? announcementBanner,
  }) async {
    await requireAdmin(session);

    final dept = await Department.db.findById(session, departmentId);
    if (dept == null) {
      throw QueueException(
        message: 'Department not found.',
        code: 'department_not_found',
      );
    }

    final updated = await Department.db.updateRow(
      session,
      dept.copyWith(
        name: name?.trim().isNotEmpty == true ? name!.trim() : dept.name,
        description: description?.trim() ?? dept.description,
        location: location?.trim().isNotEmpty == true
            ? location!.trim()
            : dept.location,
        iconName: iconName?.trim().isNotEmpty == true
            ? iconName!.trim()
            : dept.iconName,
        avgServiceMinutes: avgServiceMinutes != null
            ? (avgServiceMinutes < 1 ? 1 : avgServiceMinutes)
            : dept.avgServiceMinutes,
        isActive: isActive ?? dept.isActive,
      ),
    );

    final settings = await QueueSettings.db.findFirstRow(
      session,
      where: (t) => t.departmentId.equals(departmentId),
    );
    if (settings != null) {
      await QueueSettings.db.updateRow(
        session,
        settings.copyWith(
          maxQueueSize: maxQueueSize != null
              ? (maxQueueSize < 1 ? 1 : maxQueueSize)
              : settings.maxQueueSize,
          allowNewTokens: allowNewTokens ?? settings.allowNewTokens,
          qrVerificationRequired:
              qrVerificationRequired ?? settings.qrVerificationRequired,
          announcementBanner: announcementBanner != null
              ? (announcementBanner.trim().isEmpty
                    ? null
                    : announcementBanner.trim())
              : settings.announcementBanner,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    }

    await broadcastQueueEvent(
      session,
      eventType: QueueEventType.departmentUpdated,
      departmentId: departmentId,
      message: '${updated.name} settings updated.',
    );

    return updated;
  }

  /// Computes campus-wide and per-department queue analytics for today.
  Future<AnalyticsOverview> getAnalytics(Session session) async {
    await requireAdmin(session);

    final departments = await Department.db.find(
      session,
      orderBy: (t) => t.id,
    );
    final todayStart = startOfTodayUtc();

    final allTodayTickets = await QueueTicket.db.find(
      session,
      where: (t) => t.createdAt >= todayStart,
    );
    final allFeedback = await QueueFeedback.db.find(session);

    int totalToday = 0;
    int activeWaitingNow = 0;
    int completedToday = 0;
    final allWaits = <double>[];
    final deptStats = <DepartmentAnalytics>[];

    for (final dept in departments) {
      final deptTickets = allTodayTickets
          .where((t) => t.departmentId == dept.id)
          .toList();
      final waitingNow = deptTickets
          .where(
            (t) =>
                t.status == TicketStatus.waiting ||
                t.status == TicketStatus.called,
          )
          .length;
      final completed = deptTickets
          .where((t) => t.status == TicketStatus.completed)
          .toList();
      final skipped = deptTickets
          .where((t) => t.status == TicketStatus.skipped)
          .length;

      final deptWaits = <double>[];
      for (final t in completed) {
        final endTime = t.servingStartedAt ?? t.calledAt;
        if (endTime != null) {
          final mins = endTime.difference(t.createdAt).inSeconds / 60.0;
          if (mins >= 0) {
            deptWaits.add(mins);
            allWaits.add(mins);
          }
        }
      }

      final deptFeedback = allFeedback
          .where((f) => f.departmentId == dept.id)
          .toList();
      final avgRating = deptFeedback.isEmpty
          ? 0.0
          : deptFeedback.map((f) => f.rating).reduce((a, b) => a + b) /
                deptFeedback.length;

      totalToday += deptTickets.length;
      activeWaitingNow += waitingNow;
      completedToday += completed.length;

      deptStats.add(
        DepartmentAnalytics(
          departmentId: dept.id!,
          departmentName: dept.name,
          departmentCode: dept.code,
          totalToday: deptTickets.length,
          waitingNow: waitingNow,
          completedToday: completed.length,
          skippedToday: skipped,
          avgWaitMinutes: deptWaits.isEmpty
              ? 0.0
              : deptWaits.reduce((a, b) => a + b) / deptWaits.length,
          avgRating: avgRating,
          feedbackCount: deptFeedback.length,
        ),
      );
    }

    final overallAvgWait = allWaits.isEmpty
        ? 0.0
        : allWaits.reduce((a, b) => a + b) / allWaits.length;
    final overallAvgRating = allFeedback.isEmpty
        ? 0.0
        : allFeedback.map((f) => f.rating).reduce((a, b) => a + b) /
              allFeedback.length;

    return AnalyticsOverview(
      totalTicketsToday: totalToday,
      activeWaitingNow: activeWaitingNow,
      completedToday: completedToday,
      avgWaitMinutes: overallAvgWait,
      overallAvgRating: overallAvgRating,
      departments: deptStats,
    );
  }

  /// Returns all tickets filtered optionally by [departmentId] and [status].
  Future<List<TicketPositionInfo>> getAllTickets(
    Session session, {
    int? departmentId,
    TicketStatus? status,
    int limit = 100,
  }) async {
    await requireAdmin(session);

    final tickets = await QueueTicket.db.find(
      session,
      where: (t) {
        Expression? expr;
        if (departmentId != null) {
          expr = t.departmentId.equals(departmentId);
        }
        if (status != null) {
          final statusExpr = t.status.equals(status);
          expr = expr == null ? statusExpr : (expr & statusExpr);
        }
        return expr ?? Constant.bool(true);
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: limit.clamp(1, 250),
    );

    final results = <TicketPositionInfo>[];
    for (final t in tickets) {
      results.add(await buildTicketPositionInfo(session, t));
    }
    return results;
  }

  /// Lists all campus users with their email and staff department assignments.
  Future<List<UserSummary>> listUsers(Session session) async {
    await requireAdmin(session);

    final users = await CampusUser.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
    final allStaffProfiles = await StaffProfile.db.find(session);
    final authProfiles = await AuthServices.instance.userProfiles.admin
        .listUserProfiles(session, limit: 200);
    final emailByUserId = <UuidValue, String?>{
      for (final p in authProfiles) p.authUserId: p.email,
    };

    return users.map((u) {
      final profiles = allStaffProfiles
          .where((sp) => sp.authUserId == u.authUserId && sp.isActive)
          .toList();
      return UserSummary(
        campusUser: u,
        email: emailByUserId[u.authUserId],
        staffProfiles: profiles,
      );
    }).toList();
  }

  /// Assigns a user's role and optionally grants staff access to [departmentId].
  Future<CampusUser> assignStaffRole(
    Session session, {
    required UuidValue authUserId,
    required UserRole role,
    int? departmentId,
  }) async {
    await requireAdmin(session);

    final user = await CampusUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (user == null) {
      throw QueueException(
        message: 'User profile not found.',
        code: 'user_not_found',
      );
    }

    final scopes = <Scope>{
      if (role == UserRole.admin) ...{Scope.admin, QueueScopes.staff},
      if (role == UserRole.staff) QueueScopes.staff,
    };
    await AuthServices.instance.authUsers.update(
      session,
      authUserId: authUserId,
      scopes: scopes,
    );

    if (role == UserRole.staff && departmentId != null) {
      final existingProfile = await StaffProfile.db.findFirstRow(
        session,
        where: (t) =>
            t.authUserId.equals(authUserId) &
            t.departmentId.equals(departmentId),
      );
      if (existingProfile == null) {
        await StaffProfile.db.insertRow(
          session,
          StaffProfile(
            authUserId: authUserId,
            departmentId: departmentId,
          ),
        );
      } else if (!existingProfile.isActive) {
        await StaffProfile.db.updateRow(
          session,
          existingProfile.copyWith(isActive: true),
        );
      }
    }

    return CampusUser.db.updateRow(
      session,
      user.copyWith(
        role: role,
        assignedDepartmentId:
            departmentId ??
            (role == UserRole.student ? null : user.assignedDepartmentId),
      ),
    );
  }
}
