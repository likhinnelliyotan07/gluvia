import 'package:equatable/equatable.dart';

import '../../domain/entities/health_goal.dart';

/// View status for the health_goals feature.
enum HealthGoalsStatus { initial, loading, success, failure }

/// View state for the health_goals feature.
class HealthGoalsState extends Equatable {
  /// Creates the state.
  const HealthGoalsState({
    this.status = HealthGoalsStatus.initial,
    this.items = const <HealthGoal>[],
    this.errorMessage,
  });

  /// Current status.
  final HealthGoalsStatus status;

  /// Loaded HealthGoals.
  final List<HealthGoal> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  HealthGoalsState copyWith({
    HealthGoalsStatus? status,
    List<HealthGoal>? items,
    String? errorMessage,
  }) =>
      HealthGoalsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
