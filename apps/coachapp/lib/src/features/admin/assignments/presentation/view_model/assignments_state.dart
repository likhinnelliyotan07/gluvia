import 'package:equatable/equatable.dart';

import '../../domain/entities/assignment_record.dart';

/// View status for the assignments feature.
enum AssignmentsStatus { initial, loading, success, failure }

/// View state for the assignments feature.
class AssignmentsState extends Equatable {
  /// Creates the state.
  const AssignmentsState({
    this.status = AssignmentsStatus.initial,
    this.items = const <AssignmentRecord>[],
    this.errorMessage,
  });

  /// Current status.
  final AssignmentsStatus status;

  /// Loaded AssignmentRecords.
  final List<AssignmentRecord> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  AssignmentsState copyWith({
    AssignmentsStatus? status,
    List<AssignmentRecord>? items,
    String? errorMessage,
  }) =>
      AssignmentsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
