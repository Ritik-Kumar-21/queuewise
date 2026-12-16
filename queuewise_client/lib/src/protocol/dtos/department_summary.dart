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
import '../department.dart' as _iu70it1s;
import '../queue_settings.dart' as _ikukw7av;

abstract class DepartmentSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DepartmentSummary._({
    required this.department,
    this.settings,
    required this.waitingCount,
    required this.estimatedWaitMinutes,
    this.currentlyServingToken,
  });

  factory DepartmentSummary({
    required _iu70it1s.Department department,
    _ikukw7av.QueueSettings? settings,
    required int waitingCount,
    required int estimatedWaitMinutes,
    String? currentlyServingToken,
  }) = _DepartmentSummaryImpl;

  factory DepartmentSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DepartmentSummary(
      department: _i7neu6zj.Protocol().deserialize<_iu70it1s.Department>(
        jsonSerialization['department'],
      ),
      settings: jsonSerialization['settings'] == null
          ? null
          : _i7neu6zj.Protocol().deserialize<_ikukw7av.QueueSettings>(
              jsonSerialization['settings'],
            ),
      waitingCount: jsonSerialization['waitingCount'] as int,
      estimatedWaitMinutes: jsonSerialization['estimatedWaitMinutes'] as int,
      currentlyServingToken:
          jsonSerialization['currentlyServingToken'] as String?,
    );
  }

  _iu70it1s.Department department;

  _ikukw7av.QueueSettings? settings;

  int waitingCount;

  int estimatedWaitMinutes;

  String? currentlyServingToken;

  /// Returns a shallow copy of this [DepartmentSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DepartmentSummary copyWith({
    _iu70it1s.Department? department,
    _ikukw7av.QueueSettings? settings =
        const _UndefinedDepartmentSummary$settings(),
    int? waitingCount,
    int? estimatedWaitMinutes,
    String? currentlyServingToken,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DepartmentSummary',
      'department': department.toJson(),
      if (settings != null) 'settings': settings?.toJson(),
      'waitingCount': waitingCount,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      if (currentlyServingToken != null)
        'currentlyServingToken': currentlyServingToken,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DepartmentSummary',
      'department': department.toJsonForProtocol(),
      if (settings != null) 'settings': settings?.toJsonForProtocol(),
      'waitingCount': waitingCount,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      if (currentlyServingToken != null)
        'currentlyServingToken': currentlyServingToken,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedDepartmentSummary$settings extends _isc.UndefinedSentinel
    implements _ikukw7av.QueueSettings {
  const _UndefinedDepartmentSummary$settings();
}

class _DepartmentSummaryImpl extends DepartmentSummary {
  _DepartmentSummaryImpl({
    required _iu70it1s.Department department,
    _ikukw7av.QueueSettings? settings,
    required int waitingCount,
    required int estimatedWaitMinutes,
    String? currentlyServingToken,
  }) : super._(
         department: department,
         settings: settings,
         waitingCount: waitingCount,
         estimatedWaitMinutes: estimatedWaitMinutes,
         currentlyServingToken: currentlyServingToken,
       );

  /// Returns a shallow copy of this [DepartmentSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DepartmentSummary copyWith({
    _iu70it1s.Department? department,
    _ikukw7av.QueueSettings? settings =
        const _UndefinedDepartmentSummary$settings(),
    int? waitingCount,
    int? estimatedWaitMinutes,
    Object? currentlyServingToken = _Undefined,
  }) {
    return DepartmentSummary(
      department: department ?? this.department.copyWith(),
      settings: settings is _isc.UndefinedSentinel
          ? this.settings?.copyWith()
          : settings,
      waitingCount: waitingCount ?? this.waitingCount,
      estimatedWaitMinutes: estimatedWaitMinutes ?? this.estimatedWaitMinutes,
      currentlyServingToken: currentlyServingToken is String?
          ? currentlyServingToken
          : this.currentlyServingToken,
    );
  }
}
