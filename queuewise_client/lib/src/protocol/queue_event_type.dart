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

enum QueueEventType implements _isc.SerializableModel {
  ticketCreated,
  ticketCalled,
  ticketServing,
  ticketCompleted,
  ticketSkipped,
  ticketCancelled,
  queueStatusChanged,
  departmentUpdated,
  appointmentBooked,
  appointmentUpdated;

  static QueueEventType fromJson(String name) {
    switch (name) {
      case 'ticketCreated':
        return QueueEventType.ticketCreated;
      case 'ticketCalled':
        return QueueEventType.ticketCalled;
      case 'ticketServing':
        return QueueEventType.ticketServing;
      case 'ticketCompleted':
        return QueueEventType.ticketCompleted;
      case 'ticketSkipped':
        return QueueEventType.ticketSkipped;
      case 'ticketCancelled':
        return QueueEventType.ticketCancelled;
      case 'queueStatusChanged':
        return QueueEventType.queueStatusChanged;
      case 'departmentUpdated':
        return QueueEventType.departmentUpdated;
      case 'appointmentBooked':
        return QueueEventType.appointmentBooked;
      case 'appointmentUpdated':
        return QueueEventType.appointmentUpdated;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "QueueEventType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
