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

abstract class QueueSettings
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QueueSettings._({
    this.id,
    required this.departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    this.announcementBanner,
    DateTime? updatedAt,
  }) : maxQueueSize = maxQueueSize ?? 100,
       allowNewTokens = allowNewTokens ?? true,
       qrVerificationRequired = qrVerificationRequired ?? false,
       updatedAt = updatedAt ?? DateTime.now();

  factory QueueSettings({
    int? id,
    required int departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    String? announcementBanner,
    DateTime? updatedAt,
  }) = _QueueSettingsImpl;

  factory QueueSettings.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueSettings(
      id: jsonSerialization['id'] as int?,
      departmentId: jsonSerialization['departmentId'] as int,
      maxQueueSize: jsonSerialization['maxQueueSize'] as int?,
      allowNewTokens: jsonSerialization['allowNewTokens'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['allowNewTokens'],
            ),
      qrVerificationRequired:
          jsonSerialization['qrVerificationRequired'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['qrVerificationRequired'],
            ),
      announcementBanner: jsonSerialization['announcementBanner'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int departmentId;

  int maxQueueSize;

  bool allowNewTokens;

  bool qrVerificationRequired;

  String? announcementBanner;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QueueSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QueueSettings copyWith({
    int? id,
    int? departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    String? announcementBanner,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueSettings',
      if (id != null) 'id': id,
      'departmentId': departmentId,
      'maxQueueSize': maxQueueSize,
      'allowNewTokens': allowNewTokens,
      'qrVerificationRequired': qrVerificationRequired,
      if (announcementBanner != null) 'announcementBanner': announcementBanner,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueSettings',
      if (id != null) 'id': id,
      'departmentId': departmentId,
      'maxQueueSize': maxQueueSize,
      'allowNewTokens': allowNewTokens,
      'qrVerificationRequired': qrVerificationRequired,
      if (announcementBanner != null) 'announcementBanner': announcementBanner,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueSettingsImpl extends QueueSettings {
  _QueueSettingsImpl({
    int? id,
    required int departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    String? announcementBanner,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         departmentId: departmentId,
         maxQueueSize: maxQueueSize,
         allowNewTokens: allowNewTokens,
         qrVerificationRequired: qrVerificationRequired,
         announcementBanner: announcementBanner,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QueueSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QueueSettings copyWith({
    Object? id = _Undefined,
    int? departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    Object? announcementBanner = _Undefined,
    DateTime? updatedAt,
  }) {
    return QueueSettings(
      id: id is int? ? id : this.id,
      departmentId: departmentId ?? this.departmentId,
      maxQueueSize: maxQueueSize ?? this.maxQueueSize,
      allowNewTokens: allowNewTokens ?? this.allowNewTokens,
      qrVerificationRequired:
          qrVerificationRequired ?? this.qrVerificationRequired,
      announcementBanner: announcementBanner is String?
          ? announcementBanner
          : this.announcementBanner,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
