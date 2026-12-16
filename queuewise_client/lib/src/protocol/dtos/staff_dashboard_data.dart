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
import '../queue_ticket.dart' as _in5raq6e;

abstract class StaffDashboardData
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StaffDashboardData._({
    required this.department,
    this.settings,
    this.currentlyServing,
    required this.calledTickets,
    required this.waitingTickets,
    required this.completedTodayCount,
    required this.skippedTodayCount,
    required this.avgWaitMinutesToday,
  });

  factory StaffDashboardData({
    required _iu70it1s.Department department,
    _ikukw7av.QueueSettings? settings,
    _in5raq6e.QueueTicket? currentlyServing,
    required List<_in5raq6e.QueueTicket> calledTickets,
    required List<_in5raq6e.QueueTicket> waitingTickets,
    required int completedTodayCount,
    required int skippedTodayCount,
    required double avgWaitMinutesToday,
  }) = _StaffDashboardDataImpl;

  factory StaffDashboardData.fromJson(Map<String, dynamic> jsonSerialization) {
    return StaffDashboardData(
      department: _i7neu6zj.Protocol().deserialize<_iu70it1s.Department>(
        jsonSerialization['department'],
      ),
      settings: jsonSerialization['settings'] == null
          ? null
          : _i7neu6zj.Protocol().deserialize<_ikukw7av.QueueSettings>(
              jsonSerialization['settings'],
            ),
      currentlyServing: jsonSerialization['currentlyServing'] == null
          ? null
          : _i7neu6zj.Protocol().deserialize<_in5raq6e.QueueTicket>(
              jsonSerialization['currentlyServing'],
            ),
      calledTickets: _i7neu6zj.Protocol()
          .deserialize<List<_in5raq6e.QueueTicket>>(
            jsonSerialization['calledTickets'],
          ),
      waitingTickets: _i7neu6zj.Protocol()
          .deserialize<List<_in5raq6e.QueueTicket>>(
            jsonSerialization['waitingTickets'],
          ),
      completedTodayCount: jsonSerialization['completedTodayCount'] as int,
      skippedTodayCount: jsonSerialization['skippedTodayCount'] as int,
      avgWaitMinutesToday: (jsonSerialization['avgWaitMinutesToday'] as num)
          .toDouble(),
    );
  }

  _iu70it1s.Department department;

  _ikukw7av.QueueSettings? settings;

  _in5raq6e.QueueTicket? currentlyServing;

  List<_in5raq6e.QueueTicket> calledTickets;

  List<_in5raq6e.QueueTicket> waitingTickets;

  int completedTodayCount;

  int skippedTodayCount;

  double avgWaitMinutesToday;

  /// Returns a shallow copy of this [StaffDashboardData]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StaffDashboardData copyWith({
    _iu70it1s.Department? department,
    _ikukw7av.QueueSettings? settings =
        const _UndefinedStaffDashboardData$settings(),
    _in5raq6e.QueueTicket? currentlyServing =
        const _UndefinedStaffDashboardData$currentlyServing(),
    List<_in5raq6e.QueueTicket>? calledTickets,
    List<_in5raq6e.QueueTicket>? waitingTickets,
    int? completedTodayCount,
    int? skippedTodayCount,
    double? avgWaitMinutesToday,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StaffDashboardData',
      'department': department.toJson(),
      if (settings != null) 'settings': settings?.toJson(),
      if (currentlyServing != null)
        'currentlyServing': currentlyServing?.toJson(),
      'calledTickets': calledTickets.toJson(valueToJson: (v) => v.toJson()),
      'waitingTickets': waitingTickets.toJson(valueToJson: (v) => v.toJson()),
      'completedTodayCount': completedTodayCount,
      'skippedTodayCount': skippedTodayCount,
      'avgWaitMinutesToday': avgWaitMinutesToday,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StaffDashboardData',
      'department': department.toJsonForProtocol(),
      if (settings != null) 'settings': settings?.toJsonForProtocol(),
      if (currentlyServing != null)
        'currentlyServing': currentlyServing?.toJsonForProtocol(),
      'calledTickets': calledTickets.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'waitingTickets': waitingTickets.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'completedTodayCount': completedTodayCount,
      'skippedTodayCount': skippedTodayCount,
      'avgWaitMinutesToday': avgWaitMinutesToday,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedStaffDashboardData$settings extends _isc.UndefinedSentinel
    implements _ikukw7av.QueueSettings {
  const _UndefinedStaffDashboardData$settings();
}

class _UndefinedStaffDashboardData$currentlyServing
    extends _isc.UndefinedSentinel
    implements _in5raq6e.QueueTicket {
  const _UndefinedStaffDashboardData$currentlyServing();
}

class _StaffDashboardDataImpl extends StaffDashboardData {
  _StaffDashboardDataImpl({
    required _iu70it1s.Department department,
    _ikukw7av.QueueSettings? settings,
    _in5raq6e.QueueTicket? currentlyServing,
    required List<_in5raq6e.QueueTicket> calledTickets,
    required List<_in5raq6e.QueueTicket> waitingTickets,
    required int completedTodayCount,
    required int skippedTodayCount,
    required double avgWaitMinutesToday,
  }) : super._(
         department: department,
         settings: settings,
         currentlyServing: currentlyServing,
         calledTickets: calledTickets,
         waitingTickets: waitingTickets,
         completedTodayCount: completedTodayCount,
         skippedTodayCount: skippedTodayCount,
         avgWaitMinutesToday: avgWaitMinutesToday,
       );

  /// Returns a shallow copy of this [StaffDashboardData]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StaffDashboardData copyWith({
    _iu70it1s.Department? department,
    _ikukw7av.QueueSettings? settings =
        const _UndefinedStaffDashboardData$settings(),
    _in5raq6e.QueueTicket? currentlyServing =
        const _UndefinedStaffDashboardData$currentlyServing(),
    List<_in5raq6e.QueueTicket>? calledTickets,
    List<_in5raq6e.QueueTicket>? waitingTickets,
    int? completedTodayCount,
    int? skippedTodayCount,
    double? avgWaitMinutesToday,
  }) {
    return StaffDashboardData(
      department: department ?? this.department.copyWith(),
      settings: settings is _isc.UndefinedSentinel
          ? this.settings?.copyWith()
          : settings,
      currentlyServing: currentlyServing is _isc.UndefinedSentinel
          ? this.currentlyServing?.copyWith()
          : currentlyServing,
      calledTickets:
          calledTickets ??
          this.calledTickets.map((e0) => e0.copyWith()).toList(),
      waitingTickets:
          waitingTickets ??
          this.waitingTickets.map((e0) => e0.copyWith()).toList(),
      completedTodayCount: completedTodayCount ?? this.completedTodayCount,
      skippedTodayCount: skippedTodayCount ?? this.skippedTodayCount,
      avgWaitMinutesToday: avgWaitMinutesToday ?? this.avgWaitMinutesToday,
    );
  }
}
