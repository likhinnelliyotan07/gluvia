import 'package:equatable/equatable.dart';

import '../../domain/entities/nutrition_summary.dart';

/// View status for the nutrition feature.
enum NutritionStatus { initial, loading, success, failure }

/// View state for the nutrition feature.
class NutritionState extends Equatable {
  /// Creates the state.
  const NutritionState({
    this.status = NutritionStatus.initial,
    this.items = const <NutritionSummary>[],
    this.errorMessage,
  });

  /// Current status.
  final NutritionStatus status;

  /// Loaded NutritionSummaries.
  final List<NutritionSummary> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  NutritionState copyWith({
    NutritionStatus? status,
    List<NutritionSummary>? items,
    String? errorMessage,
  }) =>
      NutritionState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
