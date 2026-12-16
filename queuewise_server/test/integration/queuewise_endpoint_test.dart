import 'package:queuewise_server/src/generated/protocol.dart';
import 'package:queuewise_server/src/services/queue_helpers.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given QueueWise departments and student/staff/admin users',
    (sessionBuilder, endpoints) {
      late Department libraryDept;
      late Department itDept;

      late TestSessionBuilder student1;
      late TestSessionBuilder student2;
      late TestSessionBuilder staffSession;
      late TestSessionBuilder adminSession;

      setUp(() async {
        final session = sessionBuilder.build();
        const authUsers = AuthUsers();

        final s1Auth = await authUsers.create(session);
        final s2Auth = await authUsers.create(session);
        final staffAuth = await authUsers.create(
          session,
          scopes: {QueueScopes.staff},
        );
        final adminAuth = await authUsers.create(
          session,
          scopes: {Scope.admin, QueueScopes.staff},
        );

        student1 = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            s1Auth.id.toString(),
            {},
          ),
        );
        student2 = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            s2Auth.id.toString(),
            {},
          ),
        );
        staffSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            staffAuth.id.toString(),
            {QueueScopes.staff},
          ),
        );
        adminSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            adminAuth.id.toString(),
            {Scope.admin, QueueScopes.staff},
          ),
        );

        libraryDept = await Department.db.insertRow(
          session,
          Department(
            name: 'Library Help Desk',
            code: 'L',
            description: 'Book lending & research help',
            location: 'Ground Floor',
            avgServiceMinutes: 5,
          ),
        );
        await QueueSettings.db.insertRow(
          session,
          QueueSettings(departmentId: libraryDept.id!),
        );

        itDept = await Department.db.insertRow(
          session,
          Department(
            name: 'IT Support',
            code: 'I',
            description: 'Wi-Fi & portal resets',
            location: 'Room B-12',
            avgServiceMinutes: 6,
          ),
        );
        await QueueSettings.db.insertRow(
          session,
          QueueSettings(departmentId: itDept.id!),
        );

        await CampusUser.db.insert(session, [
          CampusUser(
            authUserId: s1Auth.id,
            fullName: 'Ritik Chauhan',
            campusId: 'CS-042',
            role: UserRole.student,
          ),
          CampusUser(
            authUserId: s2Auth.id,
            fullName: 'Neha Verma',
            campusId: 'EC-089',
            role: UserRole.student,
          ),
          CampusUser(
            authUserId: staffAuth.id,
            fullName: 'Priya Sharma',
            campusId: 'STF-104',
            role: UserRole.staff,
            assignedDepartmentId: libraryDept.id,
          ),
          CampusUser(
            authUserId: adminAuth.id,
            fullName: 'Dr. Vikram Mehta',
            campusId: 'ADM-001',
            role: UserRole.admin,
          ),
        ]);

        await StaffProfile.db.insertRow(
          session,
          StaffProfile(
            authUserId: staffAuth.id,
            departmentId: libraryDept.id!,
          ),
        );
      });

      tearDown(() async {
        final session = sessionBuilder.build();
        await Appointment.db.deleteWhere(
          session,
          where: (_) => Constant.bool(true),
        );
        await QueueFeedback.db.deleteWhere(
          session,
          where: (_) => Constant.bool(true),
        );
        await QueueTicket.db.deleteWhere(
          session,
          where: (_) => Constant.bool(true),
        );
        await StaffProfile.db.deleteWhere(
          session,
          where: (_) => Constant.bool(true),
        );
        await QueueSettings.db.deleteWhere(
          session,
          where: (_) => Constant.bool(true),
        );
        await Department.db.deleteWhere(
          session,
          where: (_) => Constant.bool(true),
        );
        await CampusUser.db.deleteWhere(
          session,
          where: (_) => Constant.bool(true),
        );
        await AuthUser.db.deleteWhere(
          session,
          where: (_) => Constant.bool(true),
        );
      });

      test(
        'when students join queue then sequential tokens and positions are assigned',
        () async {
          final first = await endpoints.queue.joinQueue(
            student1,
            libraryDept.id!,
            notes: 'Book renewal',
          );
          expect(first.ticket.ticketNumber, 'L001');
          expect(first.peopleAhead, 0);
          expect(first.estimatedWaitMinutes, 0);

          final second = await endpoints.queue.joinQueue(
            student2,
            libraryDept.id!,
          );
          expect(second.ticket.ticketNumber, 'L002');
          expect(second.peopleAhead, 1);
          expect(second.estimatedWaitMinutes, 5);

          await expectLater(
            endpoints.queue.joinQueue(student1, libraryDept.id!),
            throwsA(isA<QueueException>()),
          );
        },
      );

      test(
        'when student tries staff or admin endpoints then server rejects with QueueException',
        () async {
          await expectLater(
            endpoints.staff.callNext(student1, libraryDept.id!),
            throwsA(isA<QueueException>()),
          );
          await expectLater(
            endpoints.admin.getAnalytics(student1),
            throwsA(isA<QueueException>()),
          );
          await expectLater(
            endpoints.staff.getDashboard(staffSession, itDept.id!),
            throwsA(isA<QueueException>()),
          );
        },
      );

      test(
        'when staff calls, serves, completes, and student submits feedback then lifecycle & analytics update',
        () async {
          final t1 = await endpoints.queue.joinQueue(student1, libraryDept.id!);
          final t2 = await endpoints.queue.joinQueue(student2, libraryDept.id!);

          final verified = await endpoints.staff.verifyQrToken(
            staffSession,
            t1.ticket.qrCodeData,
          );
          expect(verified.ticket.id, t1.ticket.id);

          final called = await endpoints.staff.callNext(
            staffSession,
            libraryDept.id!,
          );
          expect(called?.id, t1.ticket.id);
          expect(called?.status, TicketStatus.called);

          final serving = await endpoints.staff.markServing(
            staffSession,
            t1.ticket.id!,
          );
          expect(serving.status, TicketStatus.serving);

          final pos2 = await endpoints.queue.getPosition(
            student2,
            t2.ticket.id!,
          );
          expect(pos2.currentlyServingToken, 'L001');
          expect(pos2.peopleAhead, 0);

          final completed = await endpoints.staff.completeTicket(
            staffSession,
            t1.ticket.id!,
          );
          expect(completed.status, TicketStatus.completed);

          final feedback = await endpoints.queue.submitFeedback(
            student1,
            ticketId: t1.ticket.id!,
            rating: 5,
            comment: 'Quick and helpful!',
          );
          expect(feedback.rating, 5);

          final analytics = await endpoints.admin.getAnalytics(adminSession);
          expect(analytics.totalTicketsToday, 2);
          expect(analytics.completedToday, 1);
          expect(analytics.activeWaitingNow, 1);
          expect(analytics.overallAvgRating, 5.0);
        },
      );

      test(
        'when student cancels waiting ticket then status becomes cancelled',
        () async {
          final t1 = await endpoints.queue.joinQueue(student1, libraryDept.id!);
          final cancelled = await endpoints.queue.cancelTicket(
            student1,
            t1.ticket.id!,
          );
          expect(cancelled.status, TicketStatus.cancelled);

          final history = await endpoints.queue.getHistory(student1);
          expect(history.length, 1);
          expect(history.first.ticket.status, TicketStatus.cancelled);
        },
      );

      test(
        'when watching queue updates then stream emits events on join and callNext',
        () async {
          final stream = endpoints.queue.watchUpdates(student1);
          await flushEventQueue();

          final joined = await endpoints.queue.joinQueue(
            student2,
            libraryDept.id!,
          );
          await endpoints.staff.callNext(staffSession, libraryDept.id!);

          final events = await stream.take(2).toList();
          expect(events[0].eventType, QueueEventType.ticketCreated);
          expect(events[0].ticketNumber, joined.ticket.ticketNumber);
          expect(events[1].eventType, QueueEventType.ticketCalled);
          expect(events[1].ticketNumber, joined.ticket.ticketNumber);
        },
      );

      test(
        'when staff pauses queue then joining is blocked until resumed',
        () async {
          await endpoints.staff.pauseQueue(
            staffSession,
            libraryDept.id!,
            true,
            announcementBanner: 'Lunch break until 2:00 PM',
          );

          await expectLater(
            endpoints.queue.joinQueue(student1, libraryDept.id!),
            throwsA(isA<QueueException>()),
          );

          await endpoints.staff.pauseQueue(
            staffSession,
            libraryDept.id!,
            false,
            announcementBanner: '',
          );

          final joined = await endpoints.queue.joinQueue(
            student1,
            libraryDept.id!,
          );
          expect(joined.ticket.ticketNumber, 'L001');
        },
      );

      test(
        'when student books appointment and checks in then live ticket is created and lobby board updates',
        () async {
          final tomorrow = DateTime.now().add(const Duration(days: 1));
          final slots = await endpoints.appointment.getAvailableSlots(
            student1,
            libraryDept.id!,
            tomorrow,
          );
          expect(slots, isNotEmpty);
          final firstSlot = slots.firstWhere((s) => s.isAvailable);

          final booked = await endpoints.appointment.bookAppointment(
            student1,
            departmentId: libraryDept.id!,
            slotStart: firstSlot.slotStart,
            purpose: 'Transcript verification',
          );
          expect(booked.appointment.bookingCode, startsWith('APT-L'));
          expect(booked.appointment.status, AppointmentStatus.scheduled);

          await expectLater(
            endpoints.appointment.bookAppointment(
              student1,
              departmentId: libraryDept.id!,
              slotStart: firstSlot.slotStart,
              purpose: 'Duplicate',
            ),
            throwsA(isA<QueueException>()),
          );

          final checkedInTicket = await endpoints.appointment
              .checkInAppointment(
                student1,
                booked.appointment.id!,
              );
          expect(checkedInTicket.ticket.ticketNumber, 'L001');

          await endpoints.staff.markServing(
            staffSession,
            checkedInTicket.ticket.id!,
          );

          final board = await endpoints.department.getLobbyBoard(
            sessionBuilder,
          );
          final libBoard = board.firstWhere(
            (b) => b.department.id == libraryDept.id,
          );
          expect(libBoard.currentlyServingToken, 'L001');
          expect(libBoard.waitingCount, 0);
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
