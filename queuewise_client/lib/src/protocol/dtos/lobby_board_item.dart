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

abstract class LobbyBoardItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LobbyBoardItem._({
    required this.department,
    this.currentlyServingToken,
    required this.calledTokens,
    required this.waitingCount,
    required this.estimatedWaitMinutes,
  });

  factory LobbyBoardItem({
    required _iu70it1s.Department department,
    String? currentlyServingToken,
    required List<String> calledTokens,
    required int waitingCount,
    required int estimatedWaitMinutes,
  }) = _LobbyBoardItemImpl;

  factory LobbyBoardItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return LobbyBoardItem(
      department: _i7neu6zj.Protocol().deserialize<_iu70it1s.Department>(
        jsonSerialization['department'],
      ),
      currentlyServingToken:
          jsonSerialization['currentlyServingToken'] as String?,
      calledTokens: _i7neu6zj.Protocol().deserialize<List<String>>(
        jsonSerialization['calledTokens'],
      ),
      waitingCount: jsonSerialization['waitingCount'] as int,
      estimatedWaitMinutes: jsonSerialization['estimatedWaitMinutes'] as int,
    );
  }

  _iu70it1s.Department department;

  String? currentlyServingToken;

  List<String> calledTokens;

  int waitingCount;

  int estimatedWaitMinutes;

  /// Returns a shallow copy of this [LobbyBoardItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LobbyBoardItem copyWith({
    _iu70it1s.Department? department,
    String? currentlyServingToken,
    List<String>? calledTokens,
    int? waitingCount,
    int? estimatedWaitMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LobbyBoardItem',
      'department': department.toJson(),
      if (currentlyServingToken != null)
        'currentlyServingToken': currentlyServingToken,
      'calledTokens': calledTokens.toJson(),
      'waitingCount': waitingCount,
      'estimatedWaitMinutes': estimatedWaitMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LobbyBoardItem',
      'department': department.toJsonForProtocol(),
      if (currentlyServingToken != null)
        'currentlyServingToken': currentlyServingToken,
      'calledTokens': calledTokens.toJson(),
      'waitingCount': waitingCount,
      'estimatedWaitMinutes': estimatedWaitMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LobbyBoardItemImpl extends LobbyBoardItem {
  _LobbyBoardItemImpl({
    required _iu70it1s.Department department,
    String? currentlyServingToken,
    required List<String> calledTokens,
    required int waitingCount,
    required int estimatedWaitMinutes,
  }) : super._(
         department: department,
         currentlyServingToken: currentlyServingToken,
         calledTokens: calledTokens,
         waitingCount: waitingCount,
         estimatedWaitMinutes: estimatedWaitMinutes,
       );

  /// Returns a shallow copy of this [LobbyBoardItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LobbyBoardItem copyWith({
    _iu70it1s.Department? department,
    Object? currentlyServingToken = _Undefined,
    List<String>? calledTokens,
    int? waitingCount,
    int? estimatedWaitMinutes,
  }) {
    return LobbyBoardItem(
      department: department ?? this.department.copyWith(),
      currentlyServingToken: currentlyServingToken is String?
          ? currentlyServingToken
          : this.currentlyServingToken,
      calledTokens: calledTokens ?? this.calledTokens.map((e0) => e0).toList(),
      waitingCount: waitingCount ?? this.waitingCount,
      estimatedWaitMinutes: estimatedWaitMinutes ?? this.estimatedWaitMinutes,
    );
  }
}
