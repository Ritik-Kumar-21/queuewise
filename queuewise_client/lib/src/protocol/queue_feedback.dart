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

abstract class QueueFeedback
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QueueFeedback._({
    this.id,
    required this.ticketId,
    required this.departmentId,
    required this.studentAuthUserId,
    required this.rating,
    this.comment,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory QueueFeedback({
    int? id,
    required int ticketId,
    required int departmentId,
    required _isc.UuidValue studentAuthUserId,
    required int rating,
    String? comment,
    DateTime? createdAt,
  }) = _QueueFeedbackImpl;

  factory QueueFeedback.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueFeedback(
      id: jsonSerialization['id'] as int?,
      ticketId: jsonSerialization['ticketId'] as int,
      departmentId: jsonSerialization['departmentId'] as int,
      studentAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentAuthUserId'],
      ),
      rating: jsonSerialization['rating'] as int,
      comment: jsonSerialization['comment'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int ticketId;

  int departmentId;

  _isc.UuidValue studentAuthUserId;

  int rating;

  String? comment;

  DateTime createdAt;

  /// Returns a shallow copy of this [QueueFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QueueFeedback copyWith({
    int? id,
    int? ticketId,
    int? departmentId,
    _isc.UuidValue? studentAuthUserId,
    int? rating,
    String? comment,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueFeedback',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      'departmentId': departmentId,
      'studentAuthUserId': studentAuthUserId.toJson(),
      'rating': rating,
      if (comment != null) 'comment': comment,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueFeedback',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      'departmentId': departmentId,
      'studentAuthUserId': studentAuthUserId.toJson(),
      'rating': rating,
      if (comment != null) 'comment': comment,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueFeedbackImpl extends QueueFeedback {
  _QueueFeedbackImpl({
    int? id,
    required int ticketId,
    required int departmentId,
    required _isc.UuidValue studentAuthUserId,
    required int rating,
    String? comment,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ticketId: ticketId,
         departmentId: departmentId,
         studentAuthUserId: studentAuthUserId,
         rating: rating,
         comment: comment,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [QueueFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QueueFeedback copyWith({
    Object? id = _Undefined,
    int? ticketId,
    int? departmentId,
    _isc.UuidValue? studentAuthUserId,
    int? rating,
    Object? comment = _Undefined,
    DateTime? createdAt,
  }) {
    return QueueFeedback(
      id: id is int? ? id : this.id,
      ticketId: ticketId ?? this.ticketId,
      departmentId: departmentId ?? this.departmentId,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      rating: rating ?? this.rating,
      comment: comment is String? ? comment : this.comment,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
