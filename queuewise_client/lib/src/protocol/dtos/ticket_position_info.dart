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
import '../queue_ticket.dart' as _in5raq6e;

abstract class TicketPositionInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TicketPositionInfo._({
    required this.ticket,
    required this.departmentName,
    required this.departmentCode,
    required this.departmentLocation,
    required this.isDepartmentPaused,
    this.announcementBanner,
    required this.peopleAhead,
    required this.estimatedWaitMinutes,
    this.currentlyServingToken,
    required this.hasFeedback,
  });

  factory TicketPositionInfo({
    required _in5raq6e.QueueTicket ticket,
    required String departmentName,
    required String departmentCode,
    required String departmentLocation,
    required bool isDepartmentPaused,
    String? announcementBanner,
    required int peopleAhead,
    required int estimatedWaitMinutes,
    String? currentlyServingToken,
    required bool hasFeedback,
  }) = _TicketPositionInfoImpl;

  factory TicketPositionInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return TicketPositionInfo(
      ticket: _i7neu6zj.Protocol().deserialize<_in5raq6e.QueueTicket>(
        jsonSerialization['ticket'],
      ),
      departmentName: jsonSerialization['departmentName'] as String,
      departmentCode: jsonSerialization['departmentCode'] as String,
      departmentLocation: jsonSerialization['departmentLocation'] as String,
      isDepartmentPaused: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isDepartmentPaused'],
      ),
      announcementBanner: jsonSerialization['announcementBanner'] as String?,
      peopleAhead: jsonSerialization['peopleAhead'] as int,
      estimatedWaitMinutes: jsonSerialization['estimatedWaitMinutes'] as int,
      currentlyServingToken:
          jsonSerialization['currentlyServingToken'] as String?,
      hasFeedback: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasFeedback'],
      ),
    );
  }

  _in5raq6e.QueueTicket ticket;

  String departmentName;

  String departmentCode;

  String departmentLocation;

  bool isDepartmentPaused;

  String? announcementBanner;

  int peopleAhead;

  int estimatedWaitMinutes;

  String? currentlyServingToken;

  bool hasFeedback;

  /// Returns a shallow copy of this [TicketPositionInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TicketPositionInfo copyWith({
    _in5raq6e.QueueTicket? ticket,
    String? departmentName,
    String? departmentCode,
    String? departmentLocation,
    bool? isDepartmentPaused,
    String? announcementBanner,
    int? peopleAhead,
    int? estimatedWaitMinutes,
    String? currentlyServingToken,
    bool? hasFeedback,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TicketPositionInfo',
      'ticket': ticket.toJson(),
      'departmentName': departmentName,
      'departmentCode': departmentCode,
      'departmentLocation': departmentLocation,
      'isDepartmentPaused': isDepartmentPaused,
      if (announcementBanner != null) 'announcementBanner': announcementBanner,
      'peopleAhead': peopleAhead,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      if (currentlyServingToken != null)
        'currentlyServingToken': currentlyServingToken,
      'hasFeedback': hasFeedback,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TicketPositionInfo',
      'ticket': ticket.toJsonForProtocol(),
      'departmentName': departmentName,
      'departmentCode': departmentCode,
      'departmentLocation': departmentLocation,
      'isDepartmentPaused': isDepartmentPaused,
      if (announcementBanner != null) 'announcementBanner': announcementBanner,
      'peopleAhead': peopleAhead,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      if (currentlyServingToken != null)
        'currentlyServingToken': currentlyServingToken,
      'hasFeedback': hasFeedback,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TicketPositionInfoImpl extends TicketPositionInfo {
  _TicketPositionInfoImpl({
    required _in5raq6e.QueueTicket ticket,
    required String departmentName,
    required String departmentCode,
    required String departmentLocation,
    required bool isDepartmentPaused,
    String? announcementBanner,
    required int peopleAhead,
    required int estimatedWaitMinutes,
    String? currentlyServingToken,
    required bool hasFeedback,
  }) : super._(
         ticket: ticket,
         departmentName: departmentName,
         departmentCode: departmentCode,
         departmentLocation: departmentLocation,
         isDepartmentPaused: isDepartmentPaused,
         announcementBanner: announcementBanner,
         peopleAhead: peopleAhead,
         estimatedWaitMinutes: estimatedWaitMinutes,
         currentlyServingToken: currentlyServingToken,
         hasFeedback: hasFeedback,
       );

  /// Returns a shallow copy of this [TicketPositionInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TicketPositionInfo copyWith({
    _in5raq6e.QueueTicket? ticket,
    String? departmentName,
    String? departmentCode,
    String? departmentLocation,
    bool? isDepartmentPaused,
    Object? announcementBanner = _Undefined,
    int? peopleAhead,
    int? estimatedWaitMinutes,
    Object? currentlyServingToken = _Undefined,
    bool? hasFeedback,
  }) {
    return TicketPositionInfo(
      ticket: ticket ?? this.ticket.copyWith(),
      departmentName: departmentName ?? this.departmentName,
      departmentCode: departmentCode ?? this.departmentCode,
      departmentLocation: departmentLocation ?? this.departmentLocation,
      isDepartmentPaused: isDepartmentPaused ?? this.isDepartmentPaused,
      announcementBanner: announcementBanner is String?
          ? announcementBanner
          : this.announcementBanner,
      peopleAhead: peopleAhead ?? this.peopleAhead,
      estimatedWaitMinutes: estimatedWaitMinutes ?? this.estimatedWaitMinutes,
      currentlyServingToken: currentlyServingToken is String?
          ? currentlyServingToken
          : this.currentlyServingToken,
      hasFeedback: hasFeedback ?? this.hasFeedback,
    );
  }
}
