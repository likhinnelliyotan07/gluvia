import 'package:equatable/equatable.dart';

import '../../domain/entities/patient_summary.dart';

/// View status for the patients feature.
enum PatientsStatus { initial, loading, success, failure }

/// View state for the patients feature.
class PatientsState extends Equatable {
  /// Creates the state.
  const PatientsState({
    this.status = PatientsStatus.initial,
    this.items = const <PatientSummary>[],
    this.errorMessage,
  });

  /// Current status.
  final PatientsStatus status;

  /// Loaded PatientSummaries.
  final List<PatientSummary> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  PatientsState copyWith({
    PatientsStatus? status,
    List<PatientSummary>? items,
    String? errorMessage,
  }) =>
      PatientsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
