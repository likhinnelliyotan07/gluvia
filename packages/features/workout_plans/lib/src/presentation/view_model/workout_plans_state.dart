import 'package:equatable/equatable.dart';

import '../../domain/entities/workout_plan.dart';

/// View status for the workout_plans feature.
enum WorkoutPlansStatus { initial, loading, success, failure }

/// View state for the workout_plans feature.
class WorkoutPlansState extends Equatable {
  /// Creates the state.
  const WorkoutPlansState({
    this.status = WorkoutPlansStatus.initial,
    this.items = const <WorkoutPlan>[],
    this.errorMessage,
  });

  /// Current status.
  final WorkoutPlansStatus status;

  /// Loaded WorkoutPlans.
  final List<WorkoutPlan> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  WorkoutPlansState copyWith({
    WorkoutPlansStatus? status,
    List<WorkoutPlan>? items,
    String? errorMessage,
  }) =>
      WorkoutPlansState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
