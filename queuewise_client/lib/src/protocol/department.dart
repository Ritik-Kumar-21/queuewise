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

abstract class Department
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Department._({
    this.id,
    required this.name,
    required this.code,
    required this.description,
    required this.location,
    String? iconName,
    int? avgServiceMinutes,
    bool? isActive,
    bool? isPaused,
    int? nextTokenNumber,
    this.currentServingTicketId,
    DateTime? createdAt,
  }) : iconName = iconName ?? 'business',
       avgServiceMinutes = avgServiceMinutes ?? 5,
       isActive = isActive ?? true,
       isPaused = isPaused ?? false,
       nextTokenNumber = nextTokenNumber ?? 1,
       createdAt = createdAt ?? DateTime.now();

  factory Department({
    int? id,
    required String name,
    required String code,
    required String description,
    required String location,
    String? iconName,
    int? avgServiceMinutes,
    bool? isActive,
    bool? isPaused,
    int? nextTokenNumber,
    int? currentServingTicketId,
    DateTime? createdAt,
  }) = _DepartmentImpl;

  factory Department.fromJson(Map<String, dynamic> jsonSerialization) {
    return Department(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      code: jsonSerialization['code'] as String,
      description: jsonSerialization['description'] as String,
      location: jsonSerialization['location'] as String,
      iconName: jsonSerialization['iconName'] as String?,
      avgServiceMinutes: jsonSerialization['avgServiceMinutes'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      isPaused: jsonSerialization['isPaused'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPaused']),
      nextTokenNumber: jsonSerialization['nextTokenNumber'] as int?,
      currentServingTicketId:
          jsonSerialization['currentServingTicketId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String code;

  String description;

  String location;

  String iconName;

  int avgServiceMinutes;

  bool isActive;

  bool isPaused;

  int nextTokenNumber;

  int? currentServingTicketId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Department]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Department copyWith({
    int? id,
    String? name,
    String? code,
    String? description,
    String? location,
    String? iconName,
    int? avgServiceMinutes,
    bool? isActive,
    bool? isPaused,
    int? nextTokenNumber,
    int? currentServingTicketId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Department',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'description': description,
      'location': location,
      'iconName': iconName,
      'avgServiceMinutes': avgServiceMinutes,
      'isActive': isActive,
      'isPaused': isPaused,
      'nextTokenNumber': nextTokenNumber,
      if (currentServingTicketId != null)
        'currentServingTicketId': currentServingTicketId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Department',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'description': description,
      'location': location,
      'iconName': iconName,
      'avgServiceMinutes': avgServiceMinutes,
      'isActive': isActive,
      'isPaused': isPaused,
      'nextTokenNumber': nextTokenNumber,
      if (currentServingTicketId != null)
        'currentServingTicketId': currentServingTicketId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DepartmentImpl extends Department {
  _DepartmentImpl({
    int? id,
    required String name,
    required String code,
    required String description,
    required String location,
    String? iconName,
    int? avgServiceMinutes,
    bool? isActive,
    bool? isPaused,
    int? nextTokenNumber,
    int? currentServingTicketId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         code: code,
         description: description,
         location: location,
         iconName: iconName,
         avgServiceMinutes: avgServiceMinutes,
         isActive: isActive,
         isPaused: isPaused,
         nextTokenNumber: nextTokenNumber,
         currentServingTicketId: currentServingTicketId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Department]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Department copyWith({
    Object? id = _Undefined,
    String? name,
    String? code,
    String? description,
    String? location,
    String? iconName,
    int? avgServiceMinutes,
    bool? isActive,
    bool? isPaused,
    int? nextTokenNumber,
    Object? currentServingTicketId = _Undefined,
    DateTime? createdAt,
  }) {
    return Department(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      description: description ?? this.description,
      location: location ?? this.location,
      iconName: iconName ?? this.iconName,
      avgServiceMinutes: avgServiceMinutes ?? this.avgServiceMinutes,
      isActive: isActive ?? this.isActive,
      isPaused: isPaused ?? this.isPaused,
      nextTokenNumber: nextTokenNumber ?? this.nextTokenNumber,
      currentServingTicketId: currentServingTicketId is int?
          ? currentServingTicketId
          : this.currentServingTicketId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
