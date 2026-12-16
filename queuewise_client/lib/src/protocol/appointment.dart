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
import 'appointment_status.dart' as _i3nlgzlh;

abstract class Appointment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Appointment._({
    this.id,
    required this.bookingCode,
    required this.departmentId,
    required this.studentAuthUserId,
    required this.studentName,
    required this.studentCampusId,
    required this.slotStart,
    required this.slotEnd,
    required this.purpose,
    _i3nlgzlh.AppointmentStatus? status,
    this.ticketId,
    DateTime? createdAt,
  }) : status = status ?? _i3nlgzlh.AppointmentStatus.scheduled,
       createdAt = createdAt ?? DateTime.now();

  factory Appointment({
    int? id,
    required String bookingCode,
    required int departmentId,
    required _isc.UuidValue studentAuthUserId,
    required String studentName,
    required String studentCampusId,
    required DateTime slotStart,
    required DateTime slotEnd,
    required String purpose,
    _i3nlgzlh.AppointmentStatus? status,
    int? ticketId,
    DateTime? createdAt,
  }) = _AppointmentImpl;

  factory Appointment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Appointment(
      id: jsonSerialization['id'] as int?,
      bookingCode: jsonSerialization['bookingCode'] as String,
      departmentId: jsonSerialization['departmentId'] as int,
      studentAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentAuthUserId'],
      ),
      studentName: jsonSerialization['studentName'] as String,
      studentCampusId: jsonSerialization['studentCampusId'] as String,
      slotStart: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['slotStart'],
      ),
      slotEnd: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['slotEnd'],
      ),
      purpose: jsonSerialization['purpose'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i3nlgzlh.AppointmentStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      ticketId: jsonSerialization['ticketId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String bookingCode;

  int departmentId;

  _isc.UuidValue studentAuthUserId;

  String studentName;

  String studentCampusId;

  DateTime slotStart;

  DateTime slotEnd;

  String purpose;

  _i3nlgzlh.AppointmentStatus status;

  int? ticketId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Appointment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Appointment copyWith({
    int? id,
    String? bookingCode,
    int? departmentId,
    _isc.UuidValue? studentAuthUserId,
    String? studentName,
    String? studentCampusId,
    DateTime? slotStart,
    DateTime? slotEnd,
    String? purpose,
    _i3nlgzlh.AppointmentStatus? status,
    int? ticketId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Appointment',
      if (id != null) 'id': id,
      'bookingCode': bookingCode,
      'departmentId': departmentId,
      'studentAuthUserId': studentAuthUserId.toJson(),
      'studentName': studentName,
      'studentCampusId': studentCampusId,
      'slotStart': slotStart.toJson(),
      'slotEnd': slotEnd.toJson(),
      'purpose': purpose,
      'status': status.toJson(),
      if (ticketId != null) 'ticketId': ticketId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Appointment',
      if (id != null) 'id': id,
      'bookingCode': bookingCode,
      'departmentId': departmentId,
      'studentAuthUserId': studentAuthUserId.toJson(),
      'studentName': studentName,
      'studentCampusId': studentCampusId,
      'slotStart': slotStart.toJson(),
      'slotEnd': slotEnd.toJson(),
      'purpose': purpose,
      'status': status.toJson(),
      if (ticketId != null) 'ticketId': ticketId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppointmentImpl extends Appointment {
  _AppointmentImpl({
    int? id,
    required String bookingCode,
    required int departmentId,
    required _isc.UuidValue studentAuthUserId,
    required String studentName,
    required String studentCampusId,
    required DateTime slotStart,
    required DateTime slotEnd,
    required String purpose,
    _i3nlgzlh.AppointmentStatus? status,
    int? ticketId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         bookingCode: bookingCode,
         departmentId: departmentId,
         studentAuthUserId: studentAuthUserId,
         studentName: studentName,
         studentCampusId: studentCampusId,
         slotStart: slotStart,
         slotEnd: slotEnd,
         purpose: purpose,
         status: status,
         ticketId: ticketId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Appointment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Appointment copyWith({
    Object? id = _Undefined,
    String? bookingCode,
    int? departmentId,
    _isc.UuidValue? studentAuthUserId,
    String? studentName,
    String? studentCampusId,
    DateTime? slotStart,
    DateTime? slotEnd,
    String? purpose,
    _i3nlgzlh.AppointmentStatus? status,
    Object? ticketId = _Undefined,
    DateTime? createdAt,
  }) {
    return Appointment(
      id: id is int? ? id : this.id,
      bookingCode: bookingCode ?? this.bookingCode,
      departmentId: departmentId ?? this.departmentId,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      studentName: studentName ?? this.studentName,
      studentCampusId: studentCampusId ?? this.studentCampusId,
      slotStart: slotStart ?? this.slotStart,
      slotEnd: slotEnd ?? this.slotEnd,
      purpose: purpose ?? this.purpose,
      status: status ?? this.status,
      ticketId: ticketId is int? ? ticketId : this.ticketId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
