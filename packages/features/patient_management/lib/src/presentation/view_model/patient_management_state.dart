import 'package:equatable/equatable.dart';

import '../../domain/entities/patient_profile.dart';

/// View status for the patient_management feature.
enum PatientManagementStatus { initial, loading, success, failure }

/// View state for the patient_management feature.
class PatientManagementState extends Equatable {
  /// Creates the state.
  const PatientManagementState({
    this.status = PatientManagementStatus.initial,
    this.items = const <PatientProfile>[],
    this.errorMessage,
  });

  /// Current status.
  final PatientManagementStatus status;

  /// Loaded PatientProfiles.
  final List<PatientProfile> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  PatientManagementState copyWith({
    PatientManagementStatus? status,
    List<PatientProfile>? items,
    String? errorMessage,
  }) =>
      PatientManagementState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
