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

abstract class DepartmentAnalytics
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DepartmentAnalytics._({
    required this.departmentId,
    required this.departmentName,
    required this.departmentCode,
    required this.totalToday,
    required this.waitingNow,
    required this.completedToday,
    required this.skippedToday,
    required this.avgWaitMinutes,
    required this.avgRating,
    required this.feedbackCount,
  });

  factory DepartmentAnalytics({
    required int departmentId,
    required String departmentName,
    required String departmentCode,
    required int totalToday,
    required int waitingNow,
    required int completedToday,
    required int skippedToday,
    required double avgWaitMinutes,
    required double avgRating,
    required int feedbackCount,
  }) = _DepartmentAnalyticsImpl;

  factory DepartmentAnalytics.fromJson(Map<String, dynamic> jsonSerialization) {
    return DepartmentAnalytics(
      departmentId: jsonSerialization['departmentId'] as int,
      departmentName: jsonSerialization['departmentName'] as String,
      departmentCode: jsonSerialization['departmentCode'] as String,
      totalToday: jsonSerialization['totalToday'] as int,
      waitingNow: jsonSerialization['waitingNow'] as int,
      completedToday: jsonSerialization['completedToday'] as int,
      skippedToday: jsonSerialization['skippedToday'] as int,
      avgWaitMinutes: (jsonSerialization['avgWaitMinutes'] as num).toDouble(),
      avgRating: (jsonSerialization['avgRating'] as num).toDouble(),
      feedbackCount: jsonSerialization['feedbackCount'] as int,
    );
  }

  int departmentId;

  String departmentName;

  String departmentCode;

  int totalToday;

  int waitingNow;

  int completedToday;

  int skippedToday;

  double avgWaitMinutes;

  double avgRating;

  int feedbackCount;

  /// Returns a shallow copy of this [DepartmentAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DepartmentAnalytics copyWith({
    int? departmentId,
    String? departmentName,
    String? departmentCode,
    int? totalToday,
    int? waitingNow,
    int? completedToday,
    int? skippedToday,
    double? avgWaitMinutes,
    double? avgRating,
    int? feedbackCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DepartmentAnalytics',
      'departmentId': departmentId,
      'departmentName': departmentName,
      'departmentCode': departmentCode,
      'totalToday': totalToday,
      'waitingNow': waitingNow,
      'completedToday': completedToday,
      'skippedToday': skippedToday,
      'avgWaitMinutes': avgWaitMinutes,
      'avgRating': avgRating,
      'feedbackCount': feedbackCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DepartmentAnalytics',
      'departmentId': departmentId,
      'departmentName': departmentName,
      'departmentCode': departmentCode,
      'totalToday': totalToday,
      'waitingNow': waitingNow,
      'completedToday': completedToday,
      'skippedToday': skippedToday,
      'avgWaitMinutes': avgWaitMinutes,
      'avgRating': avgRating,
      'feedbackCount': feedbackCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DepartmentAnalyticsImpl extends DepartmentAnalytics {
  _DepartmentAnalyticsImpl({
    required int departmentId,
    required String departmentName,
    required String departmentCode,
    required int totalToday,
    required int waitingNow,
    required int completedToday,
    required int skippedToday,
    required double avgWaitMinutes,
    required double avgRating,
    required int feedbackCount,
  }) : super._(
         departmentId: departmentId,
         departmentName: departmentName,
         departmentCode: departmentCode,
         totalToday: totalToday,
         waitingNow: waitingNow,
         completedToday: completedToday,
         skippedToday: skippedToday,
         avgWaitMinutes: avgWaitMinutes,
         avgRating: avgRating,
         feedbackCount: feedbackCount,
       );

  /// Returns a shallow copy of this [DepartmentAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DepartmentAnalytics copyWith({
    int? departmentId,
    String? departmentName,
    String? departmentCode,
    int? totalToday,
    int? waitingNow,
    int? completedToday,
    int? skippedToday,
    double? avgWaitMinutes,
    double? avgRating,
    int? feedbackCount,
  }) {
    return DepartmentAnalytics(
      departmentId: departmentId ?? this.departmentId,
      departmentName: departmentName ?? this.departmentName,
      departmentCode: departmentCode ?? this.departmentCode,
      totalToday: totalToday ?? this.totalToday,
      waitingNow: waitingNow ?? this.waitingNow,
      completedToday: completedToday ?? this.completedToday,
      skippedToday: skippedToday ?? this.skippedToday,
      avgWaitMinutes: avgWaitMinutes ?? this.avgWaitMinutes,
      avgRating: avgRating ?? this.avgRating,
      feedbackCount: feedbackCount ?? this.feedbackCount,
    );
  }
}
