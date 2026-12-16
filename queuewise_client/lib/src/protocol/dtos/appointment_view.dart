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
import '../appointment.dart' as _ig1x32yp;

abstract class AppointmentView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppointmentView._({
    required this.appointment,
    required this.departmentName,
    required this.departmentCode,
    required this.departmentLocation,
  });

  factory AppointmentView({
    required _ig1x32yp.Appointment appointment,
    required String departmentName,
    required String departmentCode,
    required String departmentLocation,
  }) = _AppointmentViewImpl;

  factory AppointmentView.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppointmentView(
      appointment: _i7neu6zj.Protocol().deserialize<_ig1x32yp.Appointment>(
        jsonSerialization['appointment'],
      ),
      departmentName: jsonSerialization['departmentName'] as String,
      departmentCode: jsonSerialization['departmentCode'] as String,
      departmentLocation: jsonSerialization['departmentLocation'] as String,
    );
  }

  _ig1x32yp.Appointment appointment;

  String departmentName;

  String departmentCode;

  String departmentLocation;

  /// Returns a shallow copy of this [AppointmentView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppointmentView copyWith({
    _ig1x32yp.Appointment? appointment,
    String? departmentName,
    String? departmentCode,
    String? departmentLocation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppointmentView',
      'appointment': appointment.toJson(),
      'departmentName': departmentName,
      'departmentCode': departmentCode,
      'departmentLocation': departmentLocation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppointmentView',
      'appointment': appointment.toJsonForProtocol(),
      'departmentName': departmentName,
      'departmentCode': departmentCode,
      'departmentLocation': departmentLocation,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AppointmentViewImpl extends AppointmentView {
  _AppointmentViewImpl({
    required _ig1x32yp.Appointment appointment,
    required String departmentName,
    required String departmentCode,
    required String departmentLocation,
  }) : super._(
         appointment: appointment,
         departmentName: departmentName,
         departmentCode: departmentCode,
         departmentLocation: departmentLocation,
       );

  /// Returns a shallow copy of this [AppointmentView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppointmentView copyWith({
    _ig1x32yp.Appointment? appointment,
    String? departmentName,
    String? departmentCode,
    String? departmentLocation,
  }) {
    return AppointmentView(
      appointment: appointment ?? this.appointment.copyWith(),
      departmentName: departmentName ?? this.departmentName,
      departmentCode: departmentCode ?? this.departmentCode,
      departmentLocation: departmentLocation ?? this.departmentLocation,
    );
  }
}
