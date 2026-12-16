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
import 'user_role.dart' as _ir0y0iu6;

abstract class CampusUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusUser._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fullName,
    required this.campusId,
    _ir0y0iu6.UserRole? role,
    this.assignedDepartmentId,
    DateTime? createdAt,
  }) : role = role ?? _ir0y0iu6.UserRole.student,
       createdAt = createdAt ?? DateTime.now();

  factory CampusUser({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fullName,
    required String campusId,
    _ir0y0iu6.UserRole? role,
    int? assignedDepartmentId,
    DateTime? createdAt,
  }) = _CampusUserImpl;

  factory CampusUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusUser(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i7neu6zj.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      campusId: jsonSerialization['campusId'] as String,
      role: jsonSerialization['role'] == null
          ? null
          : _ir0y0iu6.UserRole.fromJson((jsonSerialization['role'] as String)),
      assignedDepartmentId: jsonSerialization['assignedDepartmentId'] as int?,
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

  String fullName;

  String campusId;

  _ir0y0iu6.UserRole role;

  int? assignedDepartmentId;

  DateTime createdAt;

  /// Returns a shallow copy of this [CampusUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusUser copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedCampusUser$authUser(),
    String? fullName,
    String? campusId,
    _ir0y0iu6.UserRole? role,
    int? assignedDepartmentId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'campusId': campusId,
      'role': role.toJson(),
      if (assignedDepartmentId != null)
        'assignedDepartmentId': assignedDepartmentId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'campusId': campusId,
      'role': role.toJson(),
      if (assignedDepartmentId != null)
        'assignedDepartmentId': assignedDepartmentId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCampusUser$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedCampusUser$authUser();
}

class _CampusUserImpl extends CampusUser {
  _CampusUserImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fullName,
    required String campusId,
    _ir0y0iu6.UserRole? role,
    int? assignedDepartmentId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         campusId: campusId,
         role: role,
         assignedDepartmentId: assignedDepartmentId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CampusUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusUser copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedCampusUser$authUser(),
    String? fullName,
    String? campusId,
    _ir0y0iu6.UserRole? role,
    Object? assignedDepartmentId = _Undefined,
    DateTime? createdAt,
  }) {
    return CampusUser(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fullName: fullName ?? this.fullName,
      campusId: campusId ?? this.campusId,
      role: role ?? this.role,
      assignedDepartmentId: assignedDepartmentId is int?
          ? assignedDepartmentId
          : this.assignedDepartmentId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
