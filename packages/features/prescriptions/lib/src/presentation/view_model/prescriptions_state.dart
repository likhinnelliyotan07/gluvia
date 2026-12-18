import 'package:equatable/equatable.dart';

import '../../domain/entities/prescription.dart';

/// View status for the prescriptions feature.
enum PrescriptionsStatus { initial, loading, success, failure }

/// View state for the prescriptions feature.
class PrescriptionsState extends Equatable {
  /// Creates the state.
  const PrescriptionsState({
    this.status = PrescriptionsStatus.initial,
    this.items = const <Prescription>[],
    this.errorMessage,
  });

  /// Current status.
  final PrescriptionsStatus status;

  /// Loaded Prescriptions.
  final List<Prescription> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  PrescriptionsState copyWith({
    PrescriptionsStatus? status,
    List<Prescription>? items,
    String? errorMessage,
  }) =>
      PrescriptionsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
