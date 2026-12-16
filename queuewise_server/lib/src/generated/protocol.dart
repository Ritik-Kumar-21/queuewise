/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:queuewise_server/src/generated/department.dart' as _i36kfxkr;
import 'package:queuewise_server/src/generated/dtos/appointment_slot.dart'
    as _ik402j4x;
import 'package:queuewise_server/src/generated/dtos/appointment_view.dart'
    as _ik3n7q82;
import 'package:queuewise_server/src/generated/dtos/department_summary.dart'
    as _i9tkw0ri;
import 'package:queuewise_server/src/generated/dtos/lobby_board_item.dart'
    as _ie9ozvy5;
import 'package:queuewise_server/src/generated/dtos/ticket_position_info.dart'
    as _i412bag0;
import 'package:queuewise_server/src/generated/dtos/user_summary.dart'
    as _iggbk61c;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'appointment.dart' as _ihhna9u8;
import 'appointment_status.dart' as _i3nlgzlh;
import 'campus_user.dart' as _ibtwdjb5;
import 'department.dart' as _i30690kx;
import 'dtos/analytics_overview.dart' as _i7bgtu6c;
import 'dtos/appointment_slot.dart' as _ieoj52kk;
import 'dtos/appointment_view.dart' as _ide06gbu;
import 'dtos/department_analytics.dart' as _i29tr1k9;
import 'dtos/department_summary.dart' as _iz50zoha;
import 'dtos/lobby_board_item.dart' as _irjcjsvq;
import 'dtos/queue_update_event.dart' as _icd2q2dz;
import 'dtos/staff_dashboard_data.dart' as _igweh8os;
import 'dtos/ticket_position_info.dart' as _iw21jy4w;
import 'dtos/user_summary.dart' as _iz37fek5;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'queue_event_type.dart' as _ift33x43;
import 'queue_exception.dart' as _iifae5d1;
import 'queue_feedback.dart' as _it4n6ajs;
import 'queue_settings.dart' as _i11q3jjz;
import 'queue_ticket.dart' as _ir63qdqg;
import 'staff_profile.dart' as _i6ddbzbv;
import 'ticket_status.dart' as _i6gr5kxf;
import 'user_role.dart' as _ir0y0iu6;
export 'appointment.dart';
export 'appointment_status.dart';
export 'campus_user.dart';
export 'department.dart';
export 'dtos/analytics_overview.dart';
export 'dtos/appointment_slot.dart';
export 'dtos/appointment_view.dart';
export 'dtos/department_analytics.dart';
export 'dtos/department_summary.dart';
export 'dtos/lobby_board_item.dart';
export 'dtos/queue_update_event.dart';
export 'dtos/staff_dashboard_data.dart';
export 'dtos/ticket_position_info.dart';
export 'dtos/user_summary.dart';
export 'greetings/greeting.dart';
export 'queue_event_type.dart';
export 'queue_exception.dart';
export 'queue_feedback.dart';
export 'queue_settings.dart';
export 'queue_ticket.dart';
export 'staff_profile.dart';
export 'ticket_status.dart';
export 'user_role.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ihhna9u8.Appointment>,
          _is.getType<_i3nlgzlh.AppointmentStatus>,
          _is.getType<_ibtwdjb5.CampusUser>,
          _is.getType<_i30690kx.Department>,
          _is.getType<_i7bgtu6c.AnalyticsOverview>,
          _is.getType<_ieoj52kk.AppointmentSlot>,
          _is.getType<_ide06gbu.AppointmentView>,
          _is.getType<_i29tr1k9.DepartmentAnalytics>,
          _is.getType<_iz50zoha.DepartmentSummary>,
          _is.getType<_irjcjsvq.LobbyBoardItem>,
          _is.getType<_icd2q2dz.QueueUpdateEvent>,
          _is.getType<_igweh8os.StaffDashboardData>,
          _is.getType<_iw21jy4w.TicketPositionInfo>,
          _is.getType<_iz37fek5.UserSummary>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ift33x43.QueueEventType>,
          _is.getType<_iifae5d1.QueueException>,
          _is.getType<_it4n6ajs.QueueFeedback>,
          _is.getType<_i11q3jjz.QueueSettings>,
          _is.getType<_ir63qdqg.QueueTicket>,
          _is.getType<_i6ddbzbv.StaffProfile>,
          _is.getType<_i6gr5kxf.TicketStatus>,
          _is.getType<_ir0y0iu6.UserRole>,
          _is.getType<_ihhna9u8.Appointment?>,
          _is.getType<_i3nlgzlh.AppointmentStatus?>,
          _is.getType<_ibtwdjb5.CampusUser?>,
          _is.getType<_i30690kx.Department?>,
          _is.getType<_i7bgtu6c.AnalyticsOverview?>,
          _is.getType<_ieoj52kk.AppointmentSlot?>,
          _is.getType<_ide06gbu.AppointmentView?>,
          _is.getType<_i29tr1k9.DepartmentAnalytics?>,
          _is.getType<_iz50zoha.DepartmentSummary?>,
          _is.getType<_irjcjsvq.LobbyBoardItem?>,
          _is.getType<_icd2q2dz.QueueUpdateEvent?>,
          _is.getType<_igweh8os.StaffDashboardData?>,
          _is.getType<_iw21jy4w.TicketPositionInfo?>,
          _is.getType<_iz37fek5.UserSummary?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ift33x43.QueueEventType?>,
          _is.getType<_iifae5d1.QueueException?>,
          _is.getType<_it4n6ajs.QueueFeedback?>,
          _is.getType<_i11q3jjz.QueueSettings?>,
          _is.getType<_ir63qdqg.QueueTicket?>,
          _is.getType<_i6ddbzbv.StaffProfile?>,
          _is.getType<_i6gr5kxf.TicketStatus?>,
          _is.getType<_ir0y0iu6.UserRole?>,
          _is.getType<List<_i29tr1k9.DepartmentAnalytics>>,
          _is.getType<List<String>>,
          _is.getType<List<_ir63qdqg.QueueTicket>>,
          _is.getType<List<_i6ddbzbv.StaffProfile>>,
          _is.getType<List<_i412bag0.TicketPositionInfo>>,
          _is.getType<List<_iggbk61c.UserSummary>>,
          _is.getType<List<_ik402j4x.AppointmentSlot>>,
          _is.getType<List<_ik3n7q82.AppointmentView>>,
          _is.getType<List<_i36kfxkr.Department>>,
          _is.getType<List<_i9tkw0ri.DepartmentSummary>>,
          _is.getType<List<_ie9ozvy5.LobbyBoardItem>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Appointment',
          'AppointmentStatus',
          'CampusUser',
          'Department',
          'AnalyticsOverview',
          'AppointmentSlot',
          'AppointmentView',
          'DepartmentAnalytics',
          'DepartmentSummary',
          'LobbyBoardItem',
          'QueueUpdateEvent',
          'StaffDashboardData',
          'TicketPositionInfo',
          'UserSummary',
          'Greeting',
          'QueueEventType',
          'QueueException',
          'QueueFeedback',
          'QueueSettings',
          'QueueTicket',
          'StaffProfile',
          'TicketStatus',
          'UserRole',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'appointment',
      dartName: 'Appointment',
      schema: 'public',
      module: 'queuewise',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'bookingCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'studentName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'studentCampusId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'slotStart',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'slotEnd',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'purpose',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AppointmentStatus',
          columnDefault: '\'scheduled\'',
        ),
        _isp.ColumnDefinition(
          name: 'ticketId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'appointment_fk_0',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'appointment_dept_slot_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slotStart',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'appointment_student_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'campus_user',
      dartName: 'CampusUser',
      schema: 'public',
      module: 'queuewise',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'campusId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UserRole',
          columnDefault: '\'student\'',
        ),
        _isp.ColumnDefinition(
          name: 'assignedDepartmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_user_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'campus_user_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'department',
      dartName: 'Department',
      schema: 'public',
      module: 'queuewise',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'iconName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'business\'',
        ),
        _isp.ColumnDefinition(
          name: 'avgServiceMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '5',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'isPaused',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'nextTokenNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'currentServingTicketId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'department_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'queue_feedback',
      dartName: 'QueueFeedback',
      schema: 'public',
      module: 'queuewise',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ticketId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'rating',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'comment',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'queue_feedback_fk_0',
          columns: ['ticketId'],
          referenceTable: 'queue_ticket',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'queue_feedback_fk_1',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'queue_feedback_ticket_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ticketId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'queue_settings',
      dartName: 'QueueSettings',
      schema: 'public',
      module: 'queuewise',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'maxQueueSize',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'allowNewTokens',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'qrVerificationRequired',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'announcementBanner',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'queue_settings_fk_0',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'queue_settings_department_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'queue_ticket',
      dartName: 'QueueTicket',
      schema: 'public',
      module: 'queuewise',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ticketNumber',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sequenceNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'studentName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'studentCampusId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TicketStatus',
          columnDefault: '\'waiting\'',
        ),
        _isp.ColumnDefinition(
          name: 'qrCodeData',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedWaitMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'calledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'servingStartedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'queue_ticket_fk_0',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'queue_ticket_dept_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'queue_ticket_student_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'queue_ticket_qr_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'qrCodeData',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'staff_profile',
      dartName: 'StaffProfile',
      schema: 'public',
      module: 'queuewise',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'departmentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'canManageQueue',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'canVerifyQr',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'staff_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'staff_profile_fk_1',
          columns: ['departmentId'],
          referenceTable: 'department',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'staff_profile_user_dept_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departmentId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ihhna9u8.Appointment) {
      return _ihhna9u8.Appointment.fromJson(data) as T;
    }
    if (t == _i3nlgzlh.AppointmentStatus) {
      return _i3nlgzlh.AppointmentStatus.fromJson(data) as T;
    }
    if (t == _ibtwdjb5.CampusUser) {
      return _ibtwdjb5.CampusUser.fromJson(data) as T;
    }
    if (t == _i30690kx.Department) {
      return _i30690kx.Department.fromJson(data) as T;
    }
    if (t == _i7bgtu6c.AnalyticsOverview) {
      return _i7bgtu6c.AnalyticsOverview.fromJson(data) as T;
    }
    if (t == _ieoj52kk.AppointmentSlot) {
      return _ieoj52kk.AppointmentSlot.fromJson(data) as T;
    }
    if (t == _ide06gbu.AppointmentView) {
      return _ide06gbu.AppointmentView.fromJson(data) as T;
    }
    if (t == _i29tr1k9.DepartmentAnalytics) {
      return _i29tr1k9.DepartmentAnalytics.fromJson(data) as T;
    }
    if (t == _iz50zoha.DepartmentSummary) {
      return _iz50zoha.DepartmentSummary.fromJson(data) as T;
    }
    if (t == _irjcjsvq.LobbyBoardItem) {
      return _irjcjsvq.LobbyBoardItem.fromJson(data) as T;
    }
    if (t == _icd2q2dz.QueueUpdateEvent) {
      return _icd2q2dz.QueueUpdateEvent.fromJson(data) as T;
    }
    if (t == _igweh8os.StaffDashboardData) {
      return _igweh8os.StaffDashboardData.fromJson(data) as T;
    }
    if (t == _iw21jy4w.TicketPositionInfo) {
      return _iw21jy4w.TicketPositionInfo.fromJson(data) as T;
    }
    if (t == _iz37fek5.UserSummary) {
      return _iz37fek5.UserSummary.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ift33x43.QueueEventType) {
      return _ift33x43.QueueEventType.fromJson(data) as T;
    }
    if (t == _iifae5d1.QueueException) {
      return _iifae5d1.QueueException.fromJson(data) as T;
    }
    if (t == _it4n6ajs.QueueFeedback) {
      return _it4n6ajs.QueueFeedback.fromJson(data) as T;
    }
    if (t == _i11q3jjz.QueueSettings) {
      return _i11q3jjz.QueueSettings.fromJson(data) as T;
    }
    if (t == _ir63qdqg.QueueTicket) {
      return _ir63qdqg.QueueTicket.fromJson(data) as T;
    }
    if (t == _i6ddbzbv.StaffProfile) {
      return _i6ddbzbv.StaffProfile.fromJson(data) as T;
    }
    if (t == _i6gr5kxf.TicketStatus) {
      return _i6gr5kxf.TicketStatus.fromJson(data) as T;
    }
    if (t == _ir0y0iu6.UserRole) {
      return _ir0y0iu6.UserRole.fromJson(data) as T;
    }
    if (t == _is.getType<_ihhna9u8.Appointment?>()) {
      return (data != null ? _ihhna9u8.Appointment.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3nlgzlh.AppointmentStatus?>()) {
      return (data != null ? _i3nlgzlh.AppointmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibtwdjb5.CampusUser?>()) {
      return (data != null ? _ibtwdjb5.CampusUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i30690kx.Department?>()) {
      return (data != null ? _i30690kx.Department.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7bgtu6c.AnalyticsOverview?>()) {
      return (data != null ? _i7bgtu6c.AnalyticsOverview.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ieoj52kk.AppointmentSlot?>()) {
      return (data != null ? _ieoj52kk.AppointmentSlot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ide06gbu.AppointmentView?>()) {
      return (data != null ? _ide06gbu.AppointmentView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i29tr1k9.DepartmentAnalytics?>()) {
      return (data != null
              ? _i29tr1k9.DepartmentAnalytics.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iz50zoha.DepartmentSummary?>()) {
      return (data != null ? _iz50zoha.DepartmentSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_irjcjsvq.LobbyBoardItem?>()) {
      return (data != null ? _irjcjsvq.LobbyBoardItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icd2q2dz.QueueUpdateEvent?>()) {
      return (data != null ? _icd2q2dz.QueueUpdateEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igweh8os.StaffDashboardData?>()) {
      return (data != null ? _igweh8os.StaffDashboardData.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iw21jy4w.TicketPositionInfo?>()) {
      return (data != null ? _iw21jy4w.TicketPositionInfo.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iz37fek5.UserSummary?>()) {
      return (data != null ? _iz37fek5.UserSummary.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ift33x43.QueueEventType?>()) {
      return (data != null ? _ift33x43.QueueEventType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iifae5d1.QueueException?>()) {
      return (data != null ? _iifae5d1.QueueException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_it4n6ajs.QueueFeedback?>()) {
      return (data != null ? _it4n6ajs.QueueFeedback.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i11q3jjz.QueueSettings?>()) {
      return (data != null ? _i11q3jjz.QueueSettings.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir63qdqg.QueueTicket?>()) {
      return (data != null ? _ir63qdqg.QueueTicket.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6ddbzbv.StaffProfile?>()) {
      return (data != null ? _i6ddbzbv.StaffProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6gr5kxf.TicketStatus?>()) {
      return (data != null ? _i6gr5kxf.TicketStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir0y0iu6.UserRole?>()) {
      return (data != null ? _ir0y0iu6.UserRole.fromJson(data) : null) as T;
    }
    if (t == List<_i29tr1k9.DepartmentAnalytics>) {
      return (data as List)
              .map((e) => deserialize<_i29tr1k9.DepartmentAnalytics>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ir63qdqg.QueueTicket>) {
      return (data as List)
              .map((e) => deserialize<_ir63qdqg.QueueTicket>(e))
              .toList()
          as T;
    }
    if (t == List<_i6ddbzbv.StaffProfile>) {
      return (data as List)
              .map((e) => deserialize<_i6ddbzbv.StaffProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_i412bag0.TicketPositionInfo>) {
      return (data as List)
              .map((e) => deserialize<_i412bag0.TicketPositionInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_iggbk61c.UserSummary>) {
      return (data as List)
              .map((e) => deserialize<_iggbk61c.UserSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ik402j4x.AppointmentSlot>) {
      return (data as List)
              .map((e) => deserialize<_ik402j4x.AppointmentSlot>(e))
              .toList()
          as T;
    }
    if (t == List<_ik3n7q82.AppointmentView>) {
      return (data as List)
              .map((e) => deserialize<_ik3n7q82.AppointmentView>(e))
              .toList()
          as T;
    }
    if (t == List<_i36kfxkr.Department>) {
      return (data as List)
              .map((e) => deserialize<_i36kfxkr.Department>(e))
              .toList()
          as T;
    }
    if (t == List<_i9tkw0ri.DepartmentSummary>) {
      return (data as List)
              .map((e) => deserialize<_i9tkw0ri.DepartmentSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ie9ozvy5.LobbyBoardItem>) {
      return (data as List)
              .map((e) => deserialize<_ie9ozvy5.LobbyBoardItem>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ihhna9u8.Appointment => 'Appointment',
      _i3nlgzlh.AppointmentStatus => 'AppointmentStatus',
      _ibtwdjb5.CampusUser => 'CampusUser',
      _i30690kx.Department => 'Department',
      _i7bgtu6c.AnalyticsOverview => 'AnalyticsOverview',
      _ieoj52kk.AppointmentSlot => 'AppointmentSlot',
      _ide06gbu.AppointmentView => 'AppointmentView',
      _i29tr1k9.DepartmentAnalytics => 'DepartmentAnalytics',
      _iz50zoha.DepartmentSummary => 'DepartmentSummary',
      _irjcjsvq.LobbyBoardItem => 'LobbyBoardItem',
      _icd2q2dz.QueueUpdateEvent => 'QueueUpdateEvent',
      _igweh8os.StaffDashboardData => 'StaffDashboardData',
      _iw21jy4w.TicketPositionInfo => 'TicketPositionInfo',
      _iz37fek5.UserSummary => 'UserSummary',
      _izw8z7ou.Greeting => 'Greeting',
      _ift33x43.QueueEventType => 'QueueEventType',
      _iifae5d1.QueueException => 'QueueException',
      _it4n6ajs.QueueFeedback => 'QueueFeedback',
      _i11q3jjz.QueueSettings => 'QueueSettings',
      _ir63qdqg.QueueTicket => 'QueueTicket',
      _i6ddbzbv.StaffProfile => 'StaffProfile',
      _i6gr5kxf.TicketStatus => 'TicketStatus',
      _ir0y0iu6.UserRole => 'UserRole',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('queuewise.', '');
    }

    switch (data) {
      case _ihhna9u8.Appointment():
        return 'Appointment';
      case _i3nlgzlh.AppointmentStatus():
        return 'AppointmentStatus';
      case _ibtwdjb5.CampusUser():
        return 'CampusUser';
      case _i30690kx.Department():
        return 'Department';
      case _i7bgtu6c.AnalyticsOverview():
        return 'AnalyticsOverview';
      case _ieoj52kk.AppointmentSlot():
        return 'AppointmentSlot';
      case _ide06gbu.AppointmentView():
        return 'AppointmentView';
      case _i29tr1k9.DepartmentAnalytics():
        return 'DepartmentAnalytics';
      case _iz50zoha.DepartmentSummary():
        return 'DepartmentSummary';
      case _irjcjsvq.LobbyBoardItem():
        return 'LobbyBoardItem';
      case _icd2q2dz.QueueUpdateEvent():
        return 'QueueUpdateEvent';
      case _igweh8os.StaffDashboardData():
        return 'StaffDashboardData';
      case _iw21jy4w.TicketPositionInfo():
        return 'TicketPositionInfo';
      case _iz37fek5.UserSummary():
        return 'UserSummary';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ift33x43.QueueEventType():
        return 'QueueEventType';
      case _iifae5d1.QueueException():
        return 'QueueException';
      case _it4n6ajs.QueueFeedback():
        return 'QueueFeedback';
      case _i11q3jjz.QueueSettings():
        return 'QueueSettings';
      case _ir63qdqg.QueueTicket():
        return 'QueueTicket';
      case _i6ddbzbv.StaffProfile():
        return 'StaffProfile';
      case _i6gr5kxf.TicketStatus():
        return 'TicketStatus';
      case _ir0y0iu6.UserRole():
        return 'UserRole';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Appointment') {
      return deserialize<_ihhna9u8.Appointment>(data['data']);
    }
    if (dataClassName == 'AppointmentStatus') {
      return deserialize<_i3nlgzlh.AppointmentStatus>(data['data']);
    }
    if (dataClassName == 'CampusUser') {
      return deserialize<_ibtwdjb5.CampusUser>(data['data']);
    }
    if (dataClassName == 'Department') {
      return deserialize<_i30690kx.Department>(data['data']);
    }
    if (dataClassName == 'AnalyticsOverview') {
      return deserialize<_i7bgtu6c.AnalyticsOverview>(data['data']);
    }
    if (dataClassName == 'AppointmentSlot') {
      return deserialize<_ieoj52kk.AppointmentSlot>(data['data']);
    }
    if (dataClassName == 'AppointmentView') {
      return deserialize<_ide06gbu.AppointmentView>(data['data']);
    }
    if (dataClassName == 'DepartmentAnalytics') {
      return deserialize<_i29tr1k9.DepartmentAnalytics>(data['data']);
    }
    if (dataClassName == 'DepartmentSummary') {
      return deserialize<_iz50zoha.DepartmentSummary>(data['data']);
    }
    if (dataClassName == 'LobbyBoardItem') {
      return deserialize<_irjcjsvq.LobbyBoardItem>(data['data']);
    }
    if (dataClassName == 'QueueUpdateEvent') {
      return deserialize<_icd2q2dz.QueueUpdateEvent>(data['data']);
    }
    if (dataClassName == 'StaffDashboardData') {
      return deserialize<_igweh8os.StaffDashboardData>(data['data']);
    }
    if (dataClassName == 'TicketPositionInfo') {
      return deserialize<_iw21jy4w.TicketPositionInfo>(data['data']);
    }
    if (dataClassName == 'UserSummary') {
      return deserialize<_iz37fek5.UserSummary>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'QueueEventType') {
      return deserialize<_ift33x43.QueueEventType>(data['data']);
    }
    if (dataClassName == 'QueueException') {
      return deserialize<_iifae5d1.QueueException>(data['data']);
    }
    if (dataClassName == 'QueueFeedback') {
      return deserialize<_it4n6ajs.QueueFeedback>(data['data']);
    }
    if (dataClassName == 'QueueSettings') {
      return deserialize<_i11q3jjz.QueueSettings>(data['data']);
    }
    if (dataClassName == 'QueueTicket') {
      return deserialize<_ir63qdqg.QueueTicket>(data['data']);
    }
    if (dataClassName == 'StaffProfile') {
      return deserialize<_i6ddbzbv.StaffProfile>(data['data']);
    }
    if (dataClassName == 'TicketStatus') {
      return deserialize<_i6gr5kxf.TicketStatus>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_ir0y0iu6.UserRole>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('queuewise', this);
    _iacs.Protocol().registerHostProtocol('queuewise', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ihhna9u8.Appointment:
        return _ihhna9u8.Appointment.t;
      case _ibtwdjb5.CampusUser:
        return _ibtwdjb5.CampusUser.t;
      case _i30690kx.Department:
        return _i30690kx.Department.t;
      case _it4n6ajs.QueueFeedback:
        return _it4n6ajs.QueueFeedback.t;
      case _i11q3jjz.QueueSettings:
        return _i11q3jjz.QueueSettings.t;
      case _ir63qdqg.QueueTicket:
        return _ir63qdqg.QueueTicket.t;
      case _i6ddbzbv.StaffProfile:
        return _i6ddbzbv.StaffProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'queuewise';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
