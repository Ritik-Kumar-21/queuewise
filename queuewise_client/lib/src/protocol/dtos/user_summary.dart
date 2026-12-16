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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../campus_user.dart' as _i6a0w53f;
import '../staff_profile.dart' as _i56pgyt4;

abstract class UserSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserSummary._({
    required this.campusUser,
    this.email,
    required this.staffProfiles,
  });

  factory UserSummary({
    required _i6a0w53f.CampusUser campusUser,
    String? email,
    required List<_i56pgyt4.StaffProfile> staffProfiles,
  }) = _UserSummaryImpl;

  factory UserSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserSummary(
      campusUser: _i7neu6zj.Protocol().deserialize<_i6a0w53f.CampusUser>(
        jsonSerialization['campusUser'],
      ),
      email: jsonSerialization['email'] as String?,
      staffProfiles: _i7neu6zj.Protocol()
          .deserialize<List<_i56pgyt4.StaffProfile>>(
            jsonSerialization['staffProfiles'],
          ),
    );
  }

  _i6a0w53f.CampusUser campusUser;

  String? email;

  List<_i56pgyt4.StaffProfile> staffProfiles;

  /// Returns a shallow copy of this [UserSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserSummary copyWith({
    _i6a0w53f.CampusUser? campusUser,
    String? email,
    List<_i56pgyt4.StaffProfile>? staffProfiles,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserSummary',
      'campusUser': campusUser.toJson(),
      if (email != null) 'email': email,
      'staffProfiles': staffProfiles.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserSummary',
      'campusUser': campusUser.toJsonForProtocol(),
      if (email != null) 'email': email,
      'staffProfiles': staffProfiles.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserSummaryImpl extends UserSummary {
  _UserSummaryImpl({
    required _i6a0w53f.CampusUser campusUser,
    String? email,
    required List<_i56pgyt4.StaffProfile> staffProfiles,
  }) : super._(
         campusUser: campusUser,
         email: email,
         staffProfiles: staffProfiles,
       );

  /// Returns a shallow copy of this [UserSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserSummary copyWith({
    _i6a0w53f.CampusUser? campusUser,
    Object? email = _Undefined,
    List<_i56pgyt4.StaffProfile>? staffProfiles,
  }) {
    return UserSummary(
      campusUser: campusUser ?? this.campusUser.copyWith(),
      email: email is String? ? email : this.email,
      staffProfiles:
          staffProfiles ??
          this.staffProfiles.map((e0) => e0.copyWith()).toList(),
    );
  }
}
