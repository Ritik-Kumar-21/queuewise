import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import 'queue_helpers.dart';

/// Seeds default campus departments, demo accounts, and initial queue activity
/// when the database is empty. Safe to run repeatedly.
Future<void> seedInitialData(Session session) async {
  final existingDeptCount = await Department.db.count(session);
  if (existingDeptCount > 0) {
    return;
  }

  session.log('Seeding initial QueueWise campus departments and demo users...');

  final deptSpecs = [
    (
      name: 'Library Help Desk',
      code: 'L',
      description:
          'Book lending, research support, ID card clearance & reading room passes.',
      location: 'Ground Floor, Central Library',
      iconName: 'local_library',
      avgMinutes: 4,
    ),
    (
      name: 'College Admin Office',
      code: 'A',
      description:
          'Bonafide certificates, transcripts, enrollment verification & records.',
      location: 'Main Block, Room 102',
      iconName: 'admin_panel_settings',
      avgMinutes: 6,
    ),
    (
      name: 'Accounts & Fee Desk',
      code: 'F',
      description:
          'Tuition receipts, scholarship disbursements & fee structure queries.',
      location: 'Admin Wing, Counters 1–3',
      iconName: 'account_balance',
      avgMinutes: 5,
    ),
    (
      name: 'Placement Cell',
      code: 'P',
      description:
          'Resume reviews, internship NOCs, company registration & mock interviews.',
      location: 'Career Center, 2nd Floor',
      iconName: 'work',
      avgMinutes: 8,
    ),
    (
      name: 'Campus IT Support',
      code: 'I',
      description:
          'Campus Wi-Fi onboarding, student portal resets & lab software access.',
      location: 'Tech Hub, Room B-12',
      iconName: 'computer',
      avgMinutes: 6,
    ),
    (
      name: 'Lab Assistance Desk',
      code: 'B',
      description:
          'Equipment checkout, hardware kit issues & lab safety clearance.',
      location: 'Science Block, Room 204',
      iconName: 'science',
      avgMinutes: 5,
    ),
  ];

  final insertedDepts = <Department>[];
  for (final spec in deptSpecs) {
    final dept = await Department.db.insertRow(
      session,
      Department(
        name: spec.name,
        code: spec.code,
        description: spec.description,
        location: spec.location,
        iconName: spec.iconName,
        avgServiceMinutes: spec.avgMinutes,
        isActive: true,
        isPaused: false,
        nextTokenNumber: 1,
      ),
    );
    await QueueSettings.db.insertRow(
      session,
      QueueSettings(
        departmentId: dept.id!,
        maxQueueSize: 100,
        allowNewTokens: true,
        qrVerificationRequired: false,
      ),
    );
    insertedDepts.add(dept);
  }

  final libraryDept = insertedDepts.first;
  final itDept = insertedDepts[4];

  // Seed demo accounts so judges or solo demos can test Student, Staff, and Admin
  // flows immediately without manual registration, while keeping full auth.
  final studentUser = await _ensureDemoAccount(
    session,
    email: 'student@campus.edu',
    password: 'Password123!',
    fullName: 'Ritik Chauhan',
    campusId: 'CS2026-042',
    role: UserRole.student,
    scopes: {},
  );

  final staffUser = await _ensureDemoAccount(
    session,
    email: 'staff@campus.edu',
    password: 'Password123!',
    fullName: 'Priya Sharma',
    campusId: 'STF-104',
    role: UserRole.staff,
    assignedDepartmentId: libraryDept.id,
    scopes: {QueueScopes.staff},
  );

  await _ensureDemoAccount(
    session,
    email: 'admin@campus.edu',
    password: 'Password123!',
    fullName: 'Dr. Vikram Mehta',
    campusId: 'ADM-001',
    role: UserRole.admin,
    scopes: {Scope.admin, QueueScopes.staff},
  );

  if (staffUser != null) {
    for (final dept in [libraryDept, itDept, insertedDepts[1]]) {
      await StaffProfile.db.insertRow(
        session,
        StaffProfile(
          authUserId: staffUser.authUserId,
          departmentId: dept.id!,
          canManageQueue: true,
          canVerifyQr: true,
          isActive: true,
        ),
      );
    }
  }

  // Seed a realistic initial queue state for Library so dashboards look populated.
  if (studentUser != null) {
    final now = DateTime.now().toUtc();
    await QueueTicket.db.insertRow(
      session,
      QueueTicket(
        ticketNumber: 'L001',
        sequenceNumber: 1,
        departmentId: libraryDept.id!,
        studentAuthUserId: studentUser.authUserId,
        studentName: 'Aarav Patel',
        studentCampusId: 'CS2026-011',
        notes: 'Thesis binding clearance',
        status: TicketStatus.completed,
        qrCodeData: buildQrPayload(
          departmentId: libraryDept.id!,
          ticketNumber: 'L001',
          sequenceNumber: 1,
        ),
        estimatedWaitMinutes: 4,
        createdAt: now.subtract(const Duration(minutes: 25)),
        calledAt: now.subtract(const Duration(minutes: 20)),
        servingStartedAt: now.subtract(const Duration(minutes: 19)),
        completedAt: now.subtract(const Duration(minutes: 15)),
      ),
    );
    await QueueTicket.db.insertRow(
      session,
      QueueTicket(
        ticketNumber: 'L002',
        sequenceNumber: 2,
        departmentId: libraryDept.id!,
        studentAuthUserId: UuidValue.fromString(
          '00000000-0000-4000-8000-000000000002',
        ),
        studentName: 'Neha Verma',
        studentCampusId: 'EC2026-089',
        notes: 'Reference book renewal',
        status: TicketStatus.waiting,
        qrCodeData: buildQrPayload(
          departmentId: libraryDept.id!,
          ticketNumber: 'L002',
          sequenceNumber: 2,
        ),
        estimatedWaitMinutes: 4,
        createdAt: now.subtract(const Duration(minutes: 6)),
      ),
    );
    await Department.db.updateRow(
      session,
      libraryDept.copyWith(nextTokenNumber: 3),
    );
  }
}

Future<CampusUser?> _ensureDemoAccount(
  Session session, {
  required String email,
  required String password,
  required String fullName,
  required String campusId,
  required UserRole role,
  required Set<Scope> scopes,
  int? assignedDepartmentId,
}) async {
  try {
    final normalizedEmail = email.toLowerCase();
    final existingProfiles = await AuthServices.instance.userProfiles.admin
        .listUserProfiles(session, email: normalizedEmail, limit: 1);

    late UuidValue authUserId;
    if (existingProfiles.isNotEmpty) {
      authUserId = existingProfiles.first.authUserId;
    } else {
      final authUser = await AuthServices.instance.authUsers.create(
        session,
        scopes: scopes,
      );
      authUserId = authUser.id;

      await AuthServices.instance.emailIdp.admin.createEmailAuthentication(
        session,
        authUserId: authUserId,
        email: normalizedEmail,
        password: password,
      );

      await AuthServices.instance.userProfiles.createUserProfile(
        session,
        authUserId,
        UserProfileData(
          userName: fullName.split(' ').first.toLowerCase(),
          fullName: fullName,
          email: normalizedEmail,
        ),
      );
    }

    final existingCampusUser = await CampusUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existingCampusUser != null) {
      return existingCampusUser;
    }

    return await CampusUser.db.insertRow(
      session,
      CampusUser(
        authUserId: authUserId,
        fullName: fullName,
        campusId: campusId,
        role: role,
        assignedDepartmentId: assignedDepartmentId,
      ),
    );
  } catch (e, stackTrace) {
    session.log(
      'Demo account seed skipped for $email: $e',
      level: LogLevel.warning,
      stackTrace: stackTrace,
    );
    return null;
  }
}
