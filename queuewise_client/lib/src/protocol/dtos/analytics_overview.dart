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
import '../dtos/department_analytics.dart' as _imwz6kku;

abstract class AnalyticsOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AnalyticsOverview._({
    required this.totalTicketsToday,
    required this.activeWaitingNow,
    required this.completedToday,
    required this.avgWaitMinutes,
    required this.overallAvgRating,
    required this.departments,
  });

  factory AnalyticsOverview({
    required int totalTicketsToday,
    required int activeWaitingNow,
    required int completedToday,
    required double avgWaitMinutes,
    required double overallAvgRating,
    required List<_imwz6kku.DepartmentAnalytics> departments,
  }) = _AnalyticsOverviewImpl;

  factory AnalyticsOverview.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnalyticsOverview(
      totalTicketsToday: jsonSerialization['totalTicketsToday'] as int,
      activeWaitingNow: jsonSerialization['activeWaitingNow'] as int,
      completedToday: jsonSerialization['completedToday'] as int,
      avgWaitMinutes: (jsonSerialization['avgWaitMinutes'] as num).toDouble(),
      overallAvgRating: (jsonSerialization['overallAvgRating'] as num)
          .toDouble(),
      departments: _i7neu6zj.Protocol()
          .deserialize<List<_imwz6kku.DepartmentAnalytics>>(
            jsonSerialization['departments'],
          ),
    );
  }

  int totalTicketsToday;

  int activeWaitingNow;

  int completedToday;

  double avgWaitMinutes;

  double overallAvgRating;

  List<_imwz6kku.DepartmentAnalytics> departments;

  /// Returns a shallow copy of this [AnalyticsOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AnalyticsOverview copyWith({
    int? totalTicketsToday,
    int? activeWaitingNow,
    int? completedToday,
    double? avgWaitMinutes,
    double? overallAvgRating,
    List<_imwz6kku.DepartmentAnalytics>? departments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnalyticsOverview',
      'totalTicketsToday': totalTicketsToday,
      'activeWaitingNow': activeWaitingNow,
      'completedToday': completedToday,
      'avgWaitMinutes': avgWaitMinutes,
      'overallAvgRating': overallAvgRating,
      'departments': departments.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnalyticsOverview',
      'totalTicketsToday': totalTicketsToday,
      'activeWaitingNow': activeWaitingNow,
      'completedToday': completedToday,
      'avgWaitMinutes': avgWaitMinutes,
      'overallAvgRating': overallAvgRating,
      'departments': departments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AnalyticsOverviewImpl extends AnalyticsOverview {
  _AnalyticsOverviewImpl({
    required int totalTicketsToday,
    required int activeWaitingNow,
    required int completedToday,
    required double avgWaitMinutes,
    required double overallAvgRating,
    required List<_imwz6kku.DepartmentAnalytics> departments,
  }) : super._(
         totalTicketsToday: totalTicketsToday,
         activeWaitingNow: activeWaitingNow,
         completedToday: completedToday,
         avgWaitMinutes: avgWaitMinutes,
         overallAvgRating: overallAvgRating,
         departments: departments,
       );

  /// Returns a shallow copy of this [AnalyticsOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AnalyticsOverview copyWith({
    int? totalTicketsToday,
    int? activeWaitingNow,
    int? completedToday,
    double? avgWaitMinutes,
    double? overallAvgRating,
    List<_imwz6kku.DepartmentAnalytics>? departments,
  }) {
    return AnalyticsOverview(
      totalTicketsToday: totalTicketsToday ?? this.totalTicketsToday,
      activeWaitingNow: activeWaitingNow ?? this.activeWaitingNow,
      completedToday: completedToday ?? this.completedToday,
      avgWaitMinutes: avgWaitMinutes ?? this.avgWaitMinutes,
      overallAvgRating: overallAvgRating ?? this.overallAvgRating,
      departments:
          departments ?? this.departments.map((e0) => e0.copyWith()).toList(),
    );
  }
}
