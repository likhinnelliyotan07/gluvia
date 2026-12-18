import 'package:equatable/equatable.dart';

import '../../domain/entities/appointment.dart';

/// View status for the appointments feature.
enum AppointmentsStatus { initial, loading, success, failure }

/// View state for the appointments feature.
class AppointmentsState extends Equatable {
  /// Creates the state.
  const AppointmentsState({
    this.status = AppointmentsStatus.initial,
    this.items = const <Appointment>[],
    this.errorMessage,
  });

  /// Current status.
  final AppointmentsStatus status;

  /// Loaded Appointments.
  final List<Appointment> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  AppointmentsState copyWith({
    AppointmentsStatus? status,
    List<Appointment>? items,
    String? errorMessage,
  }) =>
      AppointmentsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
