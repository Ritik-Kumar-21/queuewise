/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:queuewise_client/src/protocol/appointment.dart' as _isa22ffg;
import 'package:queuewise_client/src/protocol/campus_user.dart' as _i3qh3zq7;
import 'package:queuewise_client/src/protocol/department.dart' as _iu9aqjso;
import 'package:queuewise_client/src/protocol/dtos/analytics_overview.dart'
    as _iz0ow9wq;
import 'package:queuewise_client/src/protocol/dtos/appointment_slot.dart'
    as _ifnp71eu;
import 'package:queuewise_client/src/protocol/dtos/appointment_view.dart'
    as _i0hpjluz;
import 'package:queuewise_client/src/protocol/dtos/department_summary.dart'
    as _ibvf52xp;
import 'package:queuewise_client/src/protocol/dtos/lobby_board_item.dart'
    as _iks8780o;
import 'package:queuewise_client/src/protocol/dtos/queue_update_event.dart'
    as _icon0g8n;
import 'package:queuewise_client/src/protocol/dtos/staff_dashboard_data.dart'
    as _i61hqhia;
import 'package:queuewise_client/src/protocol/dtos/ticket_position_info.dart'
    as _icor8yuq;
import 'package:queuewise_client/src/protocol/dtos/user_summary.dart'
    as _is6q0200;
import 'package:queuewise_client/src/protocol/greetings/greeting.dart'
    as _ixw7uv2w;
import 'package:queuewise_client/src/protocol/queue_feedback.dart' as _i7zrs457;
import 'package:queuewise_client/src/protocol/queue_ticket.dart' as _i1n604d7;
import 'package:queuewise_client/src/protocol/ticket_status.dart' as _ikdcbo3x;
import 'package:queuewise_client/src/protocol/user_role.dart' as _ifhkxh9z;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Exposes email/password sign-in and account registration endpoints for QueueWise.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Admin-only endpoint for department management, staff assignment, and analytics.
/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  /// Creates a new campus department and its default [QueueSettings].
  _ida.Future<_iu9aqjso.Department> createDepartment({
    required String name,
    required String code,
    required String description,
    required String location,
    required String iconName,
    required int avgServiceMinutes,
    required int maxQueueSize,
  }) => caller.callServerEndpoint<_iu9aqjso.Department>(
    'admin',
    'createDepartment',
    {
      'name': name,
      'code': code,
      'description': description,
      'location': location,
      'iconName': iconName,
      'avgServiceMinutes': avgServiceMinutes,
      'maxQueueSize': maxQueueSize,
    },
  );

  /// Updates an existing department and its [QueueSettings].
  _ida.Future<_iu9aqjso.Department> updateDepartment({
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
  }) => caller.callServerEndpoint<_iu9aqjso.Department>(
    'admin',
    'updateDepartment',
    {
      'departmentId': departmentId,
      'name': name,
      'description': description,
      'location': location,
      'iconName': iconName,
      'avgServiceMinutes': avgServiceMinutes,
      'isActive': isActive,
      'maxQueueSize': maxQueueSize,
      'allowNewTokens': allowNewTokens,
      'qrVerificationRequired': qrVerificationRequired,
      'announcementBanner': announcementBanner,
    },
  );

  /// Computes campus-wide and per-department queue analytics for today.
  _ida.Future<_iz0ow9wq.AnalyticsOverview> getAnalytics() =>
      caller.callServerEndpoint<_iz0ow9wq.AnalyticsOverview>(
        'admin',
        'getAnalytics',
        {},
      );

  /// Returns all tickets filtered optionally by [departmentId] and [status].
  _ida.Future<List<_icor8yuq.TicketPositionInfo>> getAllTickets({
    int? departmentId,
    _ikdcbo3x.TicketStatus? status,
    required int limit,
  }) => caller.callServerEndpoint<List<_icor8yuq.TicketPositionInfo>>(
    'admin',
    'getAllTickets',
    {
      'departmentId': departmentId,
      'status': status,
      'limit': limit,
    },
  );

  /// Lists all campus users with their email and staff department assignments.
  _ida.Future<List<_is6q0200.UserSummary>> listUsers() =>
      caller.callServerEndpoint<List<_is6q0200.UserSummary>>(
        'admin',
        'listUsers',
        {},
      );

  /// Assigns a user's role and optionally grants staff access to [departmentId].
  _ida.Future<_i3qh3zq7.CampusUser> assignStaffRole({
    required _isc.UuidValue authUserId,
    required _ifhkxh9z.UserRole role,
    int? departmentId,
  }) => caller.callServerEndpoint<_i3qh3zq7.CampusUser>(
    'admin',
    'assignStaffRole',
    {
      'authUserId': authUserId,
      'role': role,
      'departmentId': departmentId,
    },
  );
}

/// Endpoint for scheduling campus department appointments and checking into
/// live queues when arriving for an appointment slot.
/// {@category Endpoint}
class EndpointAppointment extends _isc.EndpointRef {
  EndpointAppointment(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'appointment';

  /// Returns available 30-minute appointment slots for [departmentId] on [date].
  _ida.Future<List<_ifnp71eu.AppointmentSlot>> getAvailableSlots(
    int departmentId,
    DateTime date,
  ) => caller.callServerEndpoint<List<_ifnp71eu.AppointmentSlot>>(
    'appointment',
    'getAvailableSlots',
    {
      'departmentId': departmentId,
      'date': date,
    },
  );

  /// Books a 30-minute appointment slot at [departmentId].
  _ida.Future<_i0hpjluz.AppointmentView> bookAppointment({
    required int departmentId,
    required DateTime slotStart,
    required String purpose,
  }) => caller.callServerEndpoint<_i0hpjluz.AppointmentView>(
    'appointment',
    'bookAppointment',
    {
      'departmentId': departmentId,
      'slotStart': slotStart,
      'purpose': purpose,
    },
  );

  /// Returns all appointments belonging to the signed-in user.
  _ida.Future<List<_i0hpjluz.AppointmentView>> getMyAppointments() =>
      caller.callServerEndpoint<List<_i0hpjluz.AppointmentView>>(
        'appointment',
        'getMyAppointments',
        {},
      );

  /// Cancels a scheduled appointment owned by the signed-in user.
  _ida.Future<_isa22ffg.Appointment> cancelAppointment(int appointmentId) =>
      caller.callServerEndpoint<_isa22ffg.Appointment>(
        'appointment',
        'cancelAppointment',
        {'appointmentId': appointmentId},
      );

  /// Checks into a scheduled appointment by issuing a live queue token.
  _ida.Future<_icor8yuq.TicketPositionInfo> checkInAppointment(
    int appointmentId,
  ) => caller.callServerEndpoint<_icor8yuq.TicketPositionInfo>(
    'appointment',
    'checkInAppointment',
    {'appointmentId': appointmentId},
  );

  /// Staff/admin endpoint to inspect appointments for [departmentId].
  _ida.Future<List<_i0hpjluz.AppointmentView>> getDepartmentAppointments(
    int departmentId,
  ) => caller.callServerEndpoint<List<_i0hpjluz.AppointmentView>>(
    'appointment',
    'getDepartmentAppointments',
    {'departmentId': departmentId},
  );
}

/// Endpoint for browsing campus departments, live queue summaries, and
/// the public lobby "Now Serving" display board.
/// {@category Endpoint}
class EndpointDepartment extends _isc.EndpointRef {
  EndpointDepartment(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'department';

  /// Returns all active campus departments ordered by ID.
  _ida.Future<List<_iu9aqjso.Department>> getAll() =>
      caller.callServerEndpoint<List<_iu9aqjso.Department>>(
        'department',
        'getAll',
        {},
      );

  /// Returns active departments enriched with live waiting counts and wait estimates.
  _ida.Future<List<_ibvf52xp.DepartmentSummary>> getSummaryList() =>
      caller.callServerEndpoint<List<_ibvf52xp.DepartmentSummary>>(
        'department',
        'getSummaryList',
        {},
      );

  /// Public read-only snapshot for campus lobby / TV display boards.
  _ida.Future<List<_iks8780o.LobbyBoardItem>> getLobbyBoard() =>
      caller.callServerEndpoint<List<_iks8780o.LobbyBoardItem>>(
        'department',
        'getLobbyBoard',
        {},
      );

  /// Public live update stream for kiosk / lobby display screens.
  _ida.Stream<_icon0g8n.QueueUpdateEvent> watchLobbyUpdates() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_icon0g8n.QueueUpdateEvent>,
        _icon0g8n.QueueUpdateEvent
      >(
        'department',
        'watchLobbyUpdates',
        {},
        {},
      );
}

/// Endpoint for reading and updating the signed-in user's campus profile.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// Returns the current user's [CampusUser] profile, creating one on first access.
  _ida.Future<_i3qh3zq7.CampusUser> getMyProfile() =>
      caller.callServerEndpoint<_i3qh3zq7.CampusUser>(
        'profile',
        'getMyProfile',
        {},
      );

  /// Updates the current user's display name and campus ID.
  _ida.Future<_i3qh3zq7.CampusUser> updateMyProfile({
    required String fullName,
    required String campusId,
  }) => caller.callServerEndpoint<_i3qh3zq7.CampusUser>(
    'profile',
    'updateMyProfile',
    {
      'fullName': fullName,
      'campusId': campusId,
    },
  );
}

/// Student-facing queue endpoint for joining queues, tracking live positions,
/// cancelling tickets, submitting feedback, and streaming real-time updates.
/// {@category Endpoint}
class EndpointQueue extends _isc.EndpointRef {
  EndpointQueue(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'queue';

  /// Atomically generates a sequential digital token for [departmentId].
  _ida.Future<_icor8yuq.TicketPositionInfo> joinQueue(
    int departmentId, {
    String? notes,
  }) => caller.callServerEndpoint<_icor8yuq.TicketPositionInfo>(
    'queue',
    'joinQueue',
    {
      'departmentId': departmentId,
      'notes': notes,
    },
  );

  /// Returns all active tickets (waiting, called, or serving) for the user.
  _ida.Future<List<_icor8yuq.TicketPositionInfo>> getMyActiveTickets() =>
      caller.callServerEndpoint<List<_icor8yuq.TicketPositionInfo>>(
        'queue',
        'getMyActiveTickets',
        {},
      );

  /// Returns the user's specified ticket or their most recent active ticket.
  _ida.Future<_icor8yuq.TicketPositionInfo?> getMyTicket({int? ticketId}) =>
      caller.callServerEndpoint<_icor8yuq.TicketPositionInfo?>(
        'queue',
        'getMyTicket',
        {'ticketId': ticketId},
      );

  /// Returns live position and wait-time details for [ticketId].
  _ida.Future<_icor8yuq.TicketPositionInfo> getPosition(int ticketId) =>
      caller.callServerEndpoint<_icor8yuq.TicketPositionInfo>(
        'queue',
        'getPosition',
        {'ticketId': ticketId},
      );

  /// Cancels an active waiting or called ticket owned by the signed-in user.
  _ida.Future<_i1n604d7.QueueTicket> cancelTicket(int ticketId) =>
      caller.callServerEndpoint<_i1n604d7.QueueTicket>(
        'queue',
        'cancelTicket',
        {'ticketId': ticketId},
      );

  /// Returns the signed-in student's past and active ticket history.
  _ida.Future<List<_icor8yuq.TicketPositionInfo>> getHistory() =>
      caller.callServerEndpoint<List<_icor8yuq.TicketPositionInfo>>(
        'queue',
        'getHistory',
        {},
      );

  /// Submits a 1–5 star feedback rating for a completed ticket.
  _ida.Future<_i7zrs457.QueueFeedback> submitFeedback({
    required int ticketId,
    required int rating,
    String? comment,
  }) => caller.callServerEndpoint<_i7zrs457.QueueFeedback>(
    'queue',
    'submitFeedback',
    {
      'ticketId': ticketId,
      'rating': rating,
      'comment': comment,
    },
  );

  /// Streams real-time queue state change events to connected clients.
  _ida.Stream<_icon0g8n.QueueUpdateEvent> watchUpdates() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_icon0g8n.QueueUpdateEvent>,
        _icon0g8n.QueueUpdateEvent
      >(
        'queue',
        'watchUpdates',
        {},
        {},
      );
}

/// Staff-facing endpoint for managing department queues, calling tokens,
/// verifying QR passes, and controlling queue availability.
/// {@category Endpoint}
class EndpointStaff extends _isc.EndpointRef {
  EndpointStaff(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'staff';

  /// Returns all departments the signed-in staff member or admin can manage.
  _ida.Future<List<_iu9aqjso.Department>> getManagedDepartments() =>
      caller.callServerEndpoint<List<_iu9aqjso.Department>>(
        'staff',
        'getManagedDepartments',
        {},
      );

  /// Loads the live staff queue dashboard for [departmentId].
  _ida.Future<_i61hqhia.StaffDashboardData> getDashboard(int departmentId) =>
      caller.callServerEndpoint<_i61hqhia.StaffDashboardData>(
        'staff',
        'getDashboard',
        {'departmentId': departmentId},
      );

  /// Calls the next waiting ticket in [departmentId].
  _ida.Future<_i1n604d7.QueueTicket?> callNext(int departmentId) =>
      caller.callServerEndpoint<_i1n604d7.QueueTicket?>(
        'staff',
        'callNext',
        {'departmentId': departmentId},
      );

  /// Transitions a waiting or called ticket to `serving`.
  _ida.Future<_i1n604d7.QueueTicket> markServing(int ticketId) =>
      caller.callServerEndpoint<_i1n604d7.QueueTicket>(
        'staff',
        'markServing',
        {'ticketId': ticketId},
      );

  /// Marks a ticket as completed and clears the department's serving pointer.
  _ida.Future<_i1n604d7.QueueTicket> completeTicket(int ticketId) =>
      caller.callServerEndpoint<_i1n604d7.QueueTicket>(
        'staff',
        'completeTicket',
        {'ticketId': ticketId},
      );

  /// Marks a waiting, called, or serving ticket as skipped.
  _ida.Future<_i1n604d7.QueueTicket> skipTicket(int ticketId) =>
      caller.callServerEndpoint<_i1n604d7.QueueTicket>(
        'staff',
        'skipTicket',
        {'ticketId': ticketId},
      );

  /// Pauses or resumes a department queue and optionally updates its banner.
  _ida.Future<_iu9aqjso.Department> pauseQueue(
    int departmentId,
    bool isPaused, {
    String? announcementBanner,
  }) => caller.callServerEndpoint<_iu9aqjso.Department>(
    'staff',
    'pauseQueue',
    {
      'departmentId': departmentId,
      'isPaused': isPaused,
      'announcementBanner': announcementBanner,
    },
  );

  /// Verifies a student's QR code payload (or exact token number) for staff check-in.
  _ida.Future<_icor8yuq.TicketPositionInfo> verifyQrToken(String qrPayload) =>
      caller.callServerEndpoint<_icor8yuq.TicketPositionInfo>(
        'staff',
        'verifyQrToken',
        {'qrPayload': qrPayload},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ixw7uv2w.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ixw7uv2w.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAdmin admin = EndpointAdmin(this);

  late final EndpointAppointment appointment = EndpointAppointment(this);

  late final EndpointDepartment department = EndpointDepartment(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointQueue queue = EndpointQueue(this);

  late final EndpointStaff staff = EndpointStaff(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'admin': admin,
    'appointment': appointment,
    'department': department,
    'profile': profile,
    'queue': queue,
    'staff': staff,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
