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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'ticket_status.dart' as _i6gr5kxf;

abstract class QueueTicket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QueueTicket._({
    this.id,
    required this.ticketNumber,
    required this.sequenceNumber,
    required this.departmentId,
    required this.studentAuthUserId,
    required this.studentName,
    required this.studentCampusId,
    this.notes,
    _i6gr5kxf.TicketStatus? status,
    required this.qrCodeData,
    int? estimatedWaitMinutes,
    DateTime? createdAt,
    this.calledAt,
    this.servingStartedAt,
    this.completedAt,
  }) : status = status ?? _i6gr5kxf.TicketStatus.waiting,
       estimatedWaitMinutes = estimatedWaitMinutes ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory QueueTicket({
    int? id,
    required String ticketNumber,
    required int sequenceNumber,
    required int departmentId,
    required _isc.UuidValue studentAuthUserId,
    required String studentName,
    required String studentCampusId,
    String? notes,
    _i6gr5kxf.TicketStatus? status,
    required String qrCodeData,
    int? estimatedWaitMinutes,
    DateTime? createdAt,
    DateTime? calledAt,
    DateTime? servingStartedAt,
    DateTime? completedAt,
  }) = _QueueTicketImpl;

  factory QueueTicket.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueTicket(
      id: jsonSerialization['id'] as int?,
      ticketNumber: jsonSerialization['ticketNumber'] as String,
      sequenceNumber: jsonSerialization['sequenceNumber'] as int,
      departmentId: jsonSerialization['departmentId'] as int,
      studentAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentAuthUserId'],
      ),
      studentName: jsonSerialization['studentName'] as String,
      studentCampusId: jsonSerialization['studentCampusId'] as String,
      notes: jsonSerialization['notes'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _i6gr5kxf.TicketStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      qrCodeData: jsonSerialization['qrCodeData'] as String,
      estimatedWaitMinutes: jsonSerialization['estimatedWaitMinutes'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      calledAt: jsonSerialization['calledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['calledAt']),
      servingStartedAt: jsonSerialization['servingStartedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['servingStartedAt'],
            ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String ticketNumber;

  int sequenceNumber;

  int departmentId;

  _isc.UuidValue studentAuthUserId;

  String studentName;

  String studentCampusId;

  String? notes;

  _i6gr5kxf.TicketStatus status;

  String qrCodeData;

  int estimatedWaitMinutes;

  DateTime createdAt;

  DateTime? calledAt;

  DateTime? servingStartedAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [QueueTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QueueTicket copyWith({
    int? id,
    String? ticketNumber,
    int? sequenceNumber,
    int? departmentId,
    _isc.UuidValue? studentAuthUserId,
    String? studentName,
    String? studentCampusId,
    String? notes,
    _i6gr5kxf.TicketStatus? status,
    String? qrCodeData,
    int? estimatedWaitMinutes,
    DateTime? createdAt,
    DateTime? calledAt = const _isc.$UndefinedDateTime(),
    DateTime? servingStartedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueTicket',
      if (id != null) 'id': id,
      'ticketNumber': ticketNumber,
      'sequenceNumber': sequenceNumber,
      'departmentId': departmentId,
      'studentAuthUserId': studentAuthUserId.toJson(),
      'studentName': studentName,
      'studentCampusId': studentCampusId,
      if (notes != null) 'notes': notes,
      'status': status.toJson(),
      'qrCodeData': qrCodeData,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      'createdAt': createdAt.toJson(),
      if (calledAt != null) 'calledAt': calledAt?.toJson(),
      if (servingStartedAt != null)
        'servingStartedAt': servingStartedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueTicket',
      if (id != null) 'id': id,
      'ticketNumber': ticketNumber,
      'sequenceNumber': sequenceNumber,
      'departmentId': departmentId,
      'studentAuthUserId': studentAuthUserId.toJson(),
      'studentName': studentName,
      'studentCampusId': studentCampusId,
      if (notes != null) 'notes': notes,
      'status': status.toJson(),
      'qrCodeData': qrCodeData,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      'createdAt': createdAt.toJson(),
      if (calledAt != null) 'calledAt': calledAt?.toJson(),
      if (servingStartedAt != null)
        'servingStartedAt': servingStartedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueTicketImpl extends QueueTicket {
  _QueueTicketImpl({
    int? id,
    required String ticketNumber,
    required int sequenceNumber,
    required int departmentId,
    required _isc.UuidValue studentAuthUserId,
    required String studentName,
    required String studentCampusId,
    String? notes,
    _i6gr5kxf.TicketStatus? status,
    required String qrCodeData,
    int? estimatedWaitMinutes,
    DateTime? createdAt,
    DateTime? calledAt,
    DateTime? servingStartedAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         ticketNumber: ticketNumber,
         sequenceNumber: sequenceNumber,
         departmentId: departmentId,
         studentAuthUserId: studentAuthUserId,
         studentName: studentName,
         studentCampusId: studentCampusId,
         notes: notes,
         status: status,
         qrCodeData: qrCodeData,
         estimatedWaitMinutes: estimatedWaitMinutes,
         createdAt: createdAt,
         calledAt: calledAt,
         servingStartedAt: servingStartedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [QueueTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QueueTicket copyWith({
    Object? id = _Undefined,
    String? ticketNumber,
    int? sequenceNumber,
    int? departmentId,
    _isc.UuidValue? studentAuthUserId,
    String? studentName,
    String? studentCampusId,
    Object? notes = _Undefined,
    _i6gr5kxf.TicketStatus? status,
    String? qrCodeData,
    int? estimatedWaitMinutes,
    DateTime? createdAt,
    DateTime? calledAt = const _isc.$UndefinedDateTime(),
    DateTime? servingStartedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return QueueTicket(
      id: id is int? ? id : this.id,
      ticketNumber: ticketNumber ?? this.ticketNumber,
      sequenceNumber: sequenceNumber ?? this.sequenceNumber,
      departmentId: departmentId ?? this.departmentId,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      studentName: studentName ?? this.studentName,
      studentCampusId: studentCampusId ?? this.studentCampusId,
      notes: notes is String? ? notes : this.notes,
      status: status ?? this.status,
      qrCodeData: qrCodeData ?? this.qrCodeData,
      estimatedWaitMinutes: estimatedWaitMinutes ?? this.estimatedWaitMinutes,
      createdAt: createdAt ?? this.createdAt,
      calledAt: calledAt is _isc.UndefinedSentinel ? this.calledAt : calledAt,
      servingStartedAt: servingStartedAt is _isc.UndefinedSentinel
          ? this.servingStartedAt
          : servingStartedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
