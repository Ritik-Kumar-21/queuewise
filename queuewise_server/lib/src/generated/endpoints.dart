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
import 'package:queuewise_server/src/generated/ticket_status.dart' as _iv4piz4b;
import 'package:queuewise_server/src/generated/user_role.dart' as _iet4i619;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/admin_endpoint.dart' as _i5t1w2d2;
import '../endpoints/appointment_endpoint.dart' as _ivwn3vsl;
import '../endpoints/department_endpoint.dart' as _il7z9g4u;
import '../endpoints/profile_endpoint.dart' as _i2cx2pww;
import '../endpoints/queue_endpoint.dart' as _iu1irfsk;
import '../endpoints/staff_endpoint.dart' as _ih67es4w;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'admin': _i5t1w2d2.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'appointment': _ivwn3vsl.AppointmentEndpoint()
        ..initialize(
          server,
          'appointment',
          null,
        ),
      'department': _il7z9g4u.DepartmentEndpoint()
        ..initialize(
          server,
          'department',
          null,
        ),
      'profile': _i2cx2pww.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'queue': _iu1irfsk.QueueEndpoint()
        ..initialize(
          server,
          'queue',
          null,
        ),
      'staff': _ih67es4w.StaffEndpoint()
        ..initialize(
          server,
          'staff',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'createDepartment': _is.MethodConnector(
          name: 'createDepartment',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'iconName': _is.ParameterDescription(
              name: 'iconName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'avgServiceMinutes': _is.ParameterDescription(
              name: 'avgServiceMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'maxQueueSize': _is.ParameterDescription(
              name: 'maxQueueSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .createDepartment(
                    session,
                    name: params['name'],
                    code: params['code'],
                    description: params['description'],
                    location: params['location'],
                    iconName: params['iconName'],
                    avgServiceMinutes: params['avgServiceMinutes'],
                    maxQueueSize: params['maxQueueSize'],
                  ),
        ),
        'updateDepartment': _is.MethodConnector(
          name: 'updateDepartment',
          params: {
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'iconName': _is.ParameterDescription(
              name: 'iconName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'avgServiceMinutes': _is.ParameterDescription(
              name: 'avgServiceMinutes',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'maxQueueSize': _is.ParameterDescription(
              name: 'maxQueueSize',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'allowNewTokens': _is.ParameterDescription(
              name: 'allowNewTokens',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'qrVerificationRequired': _is.ParameterDescription(
              name: 'qrVerificationRequired',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'announcementBanner': _is.ParameterDescription(
              name: 'announcementBanner',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .updateDepartment(
                    session,
                    departmentId: params['departmentId'],
                    name: params['name'],
                    description: params['description'],
                    location: params['location'],
                    iconName: params['iconName'],
                    avgServiceMinutes: params['avgServiceMinutes'],
                    isActive: params['isActive'],
                    maxQueueSize: params['maxQueueSize'],
                    allowNewTokens: params['allowNewTokens'],
                    qrVerificationRequired: params['qrVerificationRequired'],
                    announcementBanner: params['announcementBanner'],
                  ),
        ),
        'getAnalytics': _is.MethodConnector(
          name: 'getAnalytics',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getAnalytics(session),
        ),
        'getAllTickets': _is.MethodConnector(
          name: 'getAllTickets',
          params: {
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_iv4piz4b.TicketStatus?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).getAllTickets(
                    session,
                    departmentId: params['departmentId'],
                    status: params['status'],
                    limit: params['limit'],
                  ),
        ),
        'listUsers': _is.MethodConnector(
          name: 'listUsers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .listUsers(session),
        ),
        'assignStaffRole': _is.MethodConnector(
          name: 'assignStaffRole',
          params: {
            'authUserId': _is.ParameterDescription(
              name: 'authUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_iet4i619.UserRole>(),
              nullable: false,
            ),
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .assignStaffRole(
                    session,
                    authUserId: params['authUserId'],
                    role: params['role'],
                    departmentId: params['departmentId'],
                  ),
        ),
      },
    );
    connectors['appointment'] = _is.EndpointConnector(
      name: 'appointment',
      endpoint: endpoints['appointment']!,
      methodConnectors: {
        'getAvailableSlots': _is.MethodConnector(
          name: 'getAvailableSlots',
          params: {
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'date': _is.ParameterDescription(
              name: 'date',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['appointment'] as _ivwn3vsl.AppointmentEndpoint)
                      .getAvailableSlots(
                        session,
                        params['departmentId'],
                        params['date'],
                      ),
        ),
        'bookAppointment': _is.MethodConnector(
          name: 'bookAppointment',
          params: {
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'slotStart': _is.ParameterDescription(
              name: 'slotStart',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'purpose': _is.ParameterDescription(
              name: 'purpose',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['appointment'] as _ivwn3vsl.AppointmentEndpoint)
                      .bookAppointment(
                        session,
                        departmentId: params['departmentId'],
                        slotStart: params['slotStart'],
                        purpose: params['purpose'],
                      ),
        ),
        'getMyAppointments': _is.MethodConnector(
          name: 'getMyAppointments',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['appointment'] as _ivwn3vsl.AppointmentEndpoint)
                      .getMyAppointments(session),
        ),
        'cancelAppointment': _is.MethodConnector(
          name: 'cancelAppointment',
          params: {
            'appointmentId': _is.ParameterDescription(
              name: 'appointmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['appointment'] as _ivwn3vsl.AppointmentEndpoint)
                      .cancelAppointment(
                        session,
                        params['appointmentId'],
                      ),
        ),
        'checkInAppointment': _is.MethodConnector(
          name: 'checkInAppointment',
          params: {
            'appointmentId': _is.ParameterDescription(
              name: 'appointmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['appointment'] as _ivwn3vsl.AppointmentEndpoint)
                      .checkInAppointment(
                        session,
                        params['appointmentId'],
                      ),
        ),
        'getDepartmentAppointments': _is.MethodConnector(
          name: 'getDepartmentAppointments',
          params: {
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['appointment'] as _ivwn3vsl.AppointmentEndpoint)
                      .getDepartmentAppointments(
                        session,
                        params['departmentId'],
                      ),
        ),
      },
    );
    connectors['department'] = _is.EndpointConnector(
      name: 'department',
      endpoint: endpoints['department']!,
      methodConnectors: {
        'getAll': _is.MethodConnector(
          name: 'getAll',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .getAll(session),
        ),
        'getSummaryList': _is.MethodConnector(
          name: 'getSummaryList',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .getSummaryList(session),
        ),
        'getLobbyBoard': _is.MethodConnector(
          name: 'getLobbyBoard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                      .getLobbyBoard(session),
        ),
        'watchLobbyUpdates': _is.MethodStreamConnector(
          name: 'watchLobbyUpdates',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['department'] as _il7z9g4u.DepartmentEndpoint)
                  .watchLobbyUpdates(session),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getMyProfile(session),
        ),
        'updateMyProfile': _is.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'campusId': _is.ParameterDescription(
              name: 'campusId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateMyProfile(
                    session,
                    fullName: params['fullName'],
                    campusId: params['campusId'],
                  ),
        ),
      },
    );
    connectors['queue'] = _is.EndpointConnector(
      name: 'queue',
      endpoint: endpoints['queue']!,
      methodConnectors: {
        'joinQueue': _is.MethodConnector(
          name: 'joinQueue',
          params: {
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['queue'] as _iu1irfsk.QueueEndpoint).joinQueue(
                    session,
                    params['departmentId'],
                    notes: params['notes'],
                  ),
        ),
        'getMyActiveTickets': _is.MethodConnector(
          name: 'getMyActiveTickets',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _iu1irfsk.QueueEndpoint)
                  .getMyActiveTickets(session),
        ),
        'getMyTicket': _is.MethodConnector(
          name: 'getMyTicket',
          params: {
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['queue'] as _iu1irfsk.QueueEndpoint).getMyTicket(
                    session,
                    ticketId: params['ticketId'],
                  ),
        ),
        'getPosition': _is.MethodConnector(
          name: 'getPosition',
          params: {
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['queue'] as _iu1irfsk.QueueEndpoint).getPosition(
                    session,
                    params['ticketId'],
                  ),
        ),
        'cancelTicket': _is.MethodConnector(
          name: 'cancelTicket',
          params: {
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['queue'] as _iu1irfsk.QueueEndpoint).cancelTicket(
                    session,
                    params['ticketId'],
                  ),
        ),
        'getHistory': _is.MethodConnector(
          name: 'getHistory',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _iu1irfsk.QueueEndpoint)
                  .getHistory(session),
        ),
        'submitFeedback': _is.MethodConnector(
          name: 'submitFeedback',
          params: {
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'rating': _is.ParameterDescription(
              name: 'rating',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'comment': _is.ParameterDescription(
              name: 'comment',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _iu1irfsk.QueueEndpoint)
                  .submitFeedback(
                    session,
                    ticketId: params['ticketId'],
                    rating: params['rating'],
                    comment: params['comment'],
                  ),
        ),
        'watchUpdates': _is.MethodStreamConnector(
          name: 'watchUpdates',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['queue'] as _iu1irfsk.QueueEndpoint).watchUpdates(
                session,
              ),
        ),
      },
    );
    connectors['staff'] = _is.EndpointConnector(
      name: 'staff',
      endpoint: endpoints['staff']!,
      methodConnectors: {
        'getManagedDepartments': _is.MethodConnector(
          name: 'getManagedDepartments',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _ih67es4w.StaffEndpoint)
                  .getManagedDepartments(session),
        ),
        'getDashboard': _is.MethodConnector(
          name: 'getDashboard',
          params: {
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _ih67es4w.StaffEndpoint).getDashboard(
                    session,
                    params['departmentId'],
                  ),
        ),
        'callNext': _is.MethodConnector(
          name: 'callNext',
          params: {
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _ih67es4w.StaffEndpoint).callNext(
                    session,
                    params['departmentId'],
                  ),
        ),
        'markServing': _is.MethodConnector(
          name: 'markServing',
          params: {
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _ih67es4w.StaffEndpoint).markServing(
                    session,
                    params['ticketId'],
                  ),
        ),
        'completeTicket': _is.MethodConnector(
          name: 'completeTicket',
          params: {
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['staff'] as _ih67es4w.StaffEndpoint)
                  .completeTicket(
                    session,
                    params['ticketId'],
                  ),
        ),
        'skipTicket': _is.MethodConnector(
          name: 'skipTicket',
          params: {
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _ih67es4w.StaffEndpoint).skipTicket(
                    session,
                    params['ticketId'],
                  ),
        ),
        'pauseQueue': _is.MethodConnector(
          name: 'pauseQueue',
          params: {
            'departmentId': _is.ParameterDescription(
              name: 'departmentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isPaused': _is.ParameterDescription(
              name: 'isPaused',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'announcementBanner': _is.ParameterDescription(
              name: 'announcementBanner',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _ih67es4w.StaffEndpoint).pauseQueue(
                    session,
                    params['departmentId'],
                    params['isPaused'],
                    announcementBanner: params['announcementBanner'],
                  ),
        ),
        'verifyQrToken': _is.MethodConnector(
          name: 'verifyQrToken',
          params: {
            'qrPayload': _is.ParameterDescription(
              name: 'qrPayload',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['staff'] as _ih67es4w.StaffEndpoint).verifyQrToken(
                    session,
                    params['qrPayload'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
