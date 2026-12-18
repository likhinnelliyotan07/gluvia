import 'package:equatable/equatable.dart';

import '../../domain/entities/meal_plan.dart';

/// View status for the meal_plans feature.
enum MealPlansStatus { initial, loading, success, failure }

/// View state for the meal_plans feature.
class MealPlansState extends Equatable {
  /// Creates the state.
  const MealPlansState({
    this.status = MealPlansStatus.initial,
    this.items = const <MealPlan>[],
    this.errorMessage,
  });

  /// Current status.
  final MealPlansStatus status;

  /// Loaded MealPlans.
  final List<MealPlan> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  MealPlansState copyWith({
    MealPlansStatus? status,
    List<MealPlan>? items,
    String? errorMessage,
  }) =>
      MealPlansState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
