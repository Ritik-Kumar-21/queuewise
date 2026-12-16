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
import 'package:queuewise_client/src/protocol/protocol.dart' as _i7neu6zj;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class StaffProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StaffProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.departmentId,
    bool? canManageQueue,
    bool? canVerifyQr,
    bool? isActive,
    DateTime? createdAt,
  }) : canManageQueue = canManageQueue ?? true,
       canVerifyQr = canVerifyQr ?? true,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory StaffProfile({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int departmentId,
    bool? canManageQueue,
    bool? canVerifyQr,
    bool? isActive,
    DateTime? createdAt,
  }) = _StaffProfileImpl;

  factory StaffProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return StaffProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i7neu6zj.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      departmentId: jsonSerialization['departmentId'] as int,
      canManageQueue: jsonSerialization['canManageQueue'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['canManageQueue'],
            ),
      canVerifyQr: jsonSerialization['canVerifyQr'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['canVerifyQr']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  int departmentId;

  bool canManageQueue;

  bool canVerifyQr;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [StaffProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StaffProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedStaffProfile$authUser(),
    int? departmentId,
    bool? canManageQueue,
    bool? canVerifyQr,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StaffProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'departmentId': departmentId,
      'canManageQueue': canManageQueue,
      'canVerifyQr': canVerifyQr,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StaffProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'departmentId': departmentId,
      'canManageQueue': canManageQueue,
      'canVerifyQr': canVerifyQr,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStaffProfile$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedStaffProfile$authUser();
}

class _StaffProfileImpl extends StaffProfile {
  _StaffProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int departmentId,
    bool? canManageQueue,
    bool? canVerifyQr,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         departmentId: departmentId,
         canManageQueue: canManageQueue,
         canVerifyQr: canVerifyQr,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StaffProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StaffProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedStaffProfile$authUser(),
    int? departmentId,
    bool? canManageQueue,
    bool? canVerifyQr,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return StaffProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      departmentId: departmentId ?? this.departmentId,
      canManageQueue: canManageQueue ?? this.canManageQueue,
      canVerifyQr: canVerifyQr ?? this.canVerifyQr,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
