import 'package:equatable/equatable.dart';

import '../../domain/entities/managed_doctor.dart';

/// View status for the doctor_management feature.
enum DoctorManagementStatus { initial, loading, success, failure }

/// View state for the doctor_management feature.
class DoctorManagementState extends Equatable {
  /// Creates the state.
  const DoctorManagementState({
    this.status = DoctorManagementStatus.initial,
    this.items = const <ManagedDoctor>[],
    this.errorMessage,
  });

  /// Current status.
  final DoctorManagementStatus status;

  /// Loaded ManagedDoctors.
  final List<ManagedDoctor> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  DoctorManagementState copyWith({
    DoctorManagementStatus? status,
    List<ManagedDoctor>? items,
    String? errorMessage,
  }) =>
      DoctorManagementState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
