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

abstract class AppointmentSlot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppointmentSlot._({
    required this.slotStart,
    required this.slotEnd,
    required this.bookedCount,
    required this.capacity,
    required this.isAvailable,
  });

  factory AppointmentSlot({
    required DateTime slotStart,
    required DateTime slotEnd,
    required int bookedCount,
    required int capacity,
    required bool isAvailable,
  }) = _AppointmentSlotImpl;

  factory AppointmentSlot.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppointmentSlot(
      slotStart: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['slotStart'],
      ),
      slotEnd: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['slotEnd'],
      ),
      bookedCount: jsonSerialization['bookedCount'] as int,
      capacity: jsonSerialization['capacity'] as int,
      isAvailable: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isAvailable'],
      ),
    );
  }

  DateTime slotStart;

  DateTime slotEnd;

  int bookedCount;

  int capacity;

  bool isAvailable;

  /// Returns a shallow copy of this [AppointmentSlot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppointmentSlot copyWith({
    DateTime? slotStart,
    DateTime? slotEnd,
    int? bookedCount,
    int? capacity,
    bool? isAvailable,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppointmentSlot',
      'slotStart': slotStart.toJson(),
      'slotEnd': slotEnd.toJson(),
      'bookedCount': bookedCount,
      'capacity': capacity,
      'isAvailable': isAvailable,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppointmentSlot',
      'slotStart': slotStart.toJson(),
      'slotEnd': slotEnd.toJson(),
      'bookedCount': bookedCount,
      'capacity': capacity,
      'isAvailable': isAvailable,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AppointmentSlotImpl extends AppointmentSlot {
  _AppointmentSlotImpl({
    required DateTime slotStart,
    required DateTime slotEnd,
    required int bookedCount,
    required int capacity,
    required bool isAvailable,
  }) : super._(
         slotStart: slotStart,
         slotEnd: slotEnd,
         bookedCount: bookedCount,
         capacity: capacity,
         isAvailable: isAvailable,
       );

  /// Returns a shallow copy of this [AppointmentSlot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppointmentSlot copyWith({
    DateTime? slotStart,
    DateTime? slotEnd,
    int? bookedCount,
    int? capacity,
    bool? isAvailable,
  }) {
    return AppointmentSlot(
      slotStart: slotStart ?? this.slotStart,
      slotEnd: slotEnd ?? this.slotEnd,
      bookedCount: bookedCount ?? this.bookedCount,
      capacity: capacity ?? this.capacity,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}
