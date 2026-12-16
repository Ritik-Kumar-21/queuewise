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
import '../queue_event_type.dart' as _i3ovoqmx;

abstract class QueueUpdateEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QueueUpdateEvent._({
    required this.eventType,
    required this.departmentId,
    this.ticketId,
    this.ticketNumber,
    required this.message,
    required this.timestamp,
  });

  factory QueueUpdateEvent({
    required _i3ovoqmx.QueueEventType eventType,
    required int departmentId,
    int? ticketId,
    String? ticketNumber,
    required String message,
    required DateTime timestamp,
  }) = _QueueUpdateEventImpl;

  factory QueueUpdateEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueUpdateEvent(
      eventType: _i3ovoqmx.QueueEventType.fromJson(
        (jsonSerialization['eventType'] as String),
      ),
      departmentId: jsonSerialization['departmentId'] as int,
      ticketId: jsonSerialization['ticketId'] as int?,
      ticketNumber: jsonSerialization['ticketNumber'] as String?,
      message: jsonSerialization['message'] as String,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  _i3ovoqmx.QueueEventType eventType;

  int departmentId;

  int? ticketId;

  String? ticketNumber;

  String message;

  DateTime timestamp;

  /// Returns a shallow copy of this [QueueUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QueueUpdateEvent copyWith({
    _i3ovoqmx.QueueEventType? eventType,
    int? departmentId,
    int? ticketId,
    String? ticketNumber,
    String? message,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueUpdateEvent',
      'eventType': eventType.toJson(),
      'departmentId': departmentId,
      if (ticketId != null) 'ticketId': ticketId,
      if (ticketNumber != null) 'ticketNumber': ticketNumber,
      'message': message,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueUpdateEvent',
      'eventType': eventType.toJson(),
      'departmentId': departmentId,
      if (ticketId != null) 'ticketId': ticketId,
      if (ticketNumber != null) 'ticketNumber': ticketNumber,
      'message': message,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueUpdateEventImpl extends QueueUpdateEvent {
  _QueueUpdateEventImpl({
    required _i3ovoqmx.QueueEventType eventType,
    required int departmentId,
    int? ticketId,
    String? ticketNumber,
    required String message,
    required DateTime timestamp,
  }) : super._(
         eventType: eventType,
         departmentId: departmentId,
         ticketId: ticketId,
         ticketNumber: ticketNumber,
         message: message,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [QueueUpdateEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QueueUpdateEvent copyWith({
    _i3ovoqmx.QueueEventType? eventType,
    int? departmentId,
    Object? ticketId = _Undefined,
    Object? ticketNumber = _Undefined,
    String? message,
    DateTime? timestamp,
  }) {
    return QueueUpdateEvent(
      eventType: eventType ?? this.eventType,
      departmentId: departmentId ?? this.departmentId,
      ticketId: ticketId is int? ? ticketId : this.ticketId,
      ticketNumber: ticketNumber is String? ? ticketNumber : this.ticketNumber,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
