import 'package:equatable/equatable.dart';

import '../../domain/entities/assessment_record.dart';

/// View status for the assessments feature.
enum AssessmentsStatus { initial, loading, success, failure }

/// View state for the assessments feature.
class AssessmentsState extends Equatable {
  /// Creates the state.
  const AssessmentsState({
    this.status = AssessmentsStatus.initial,
    this.items = const <AssessmentRecord>[],
    this.errorMessage,
  });

  /// Current status.
  final AssessmentsStatus status;

  /// Loaded AssessmentRecords.
  final List<AssessmentRecord> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  AssessmentsState copyWith({
    AssessmentsStatus? status,
    List<AssessmentRecord>? items,
    String? errorMessage,
  }) =>
      AssessmentsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
