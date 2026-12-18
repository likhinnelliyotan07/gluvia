import 'package:equatable/equatable.dart';

import '../../domain/entities/patient_workspace.dart';

/// View status for the patient_workspace feature.
enum PatientWorkspaceStatus { initial, loading, success, failure }

/// View state for the patient_workspace feature.
class PatientWorkspaceState extends Equatable {
  /// Creates the state.
  const PatientWorkspaceState({
    this.status = PatientWorkspaceStatus.initial,
    this.items = const <PatientWorkspace>[],
    this.errorMessage,
  });

  /// Current status.
  final PatientWorkspaceStatus status;

  /// Loaded PatientWorkspaces.
  final List<PatientWorkspace> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  PatientWorkspaceState copyWith({
    PatientWorkspaceStatus? status,
    List<PatientWorkspace>? items,
    String? errorMessage,
  }) =>
      PatientWorkspaceState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
