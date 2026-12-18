import 'package:equatable/equatable.dart';

import '../../domain/entities/food_diary_entry.dart';

/// View status for the food_diary feature.
enum FoodDiaryStatus { initial, loading, success, failure }

/// View state for the food_diary feature.
class FoodDiaryState extends Equatable {
  /// Creates the state.
  const FoodDiaryState({
    this.status = FoodDiaryStatus.initial,
    this.items = const <FoodDiaryEntry>[],
    this.errorMessage,
  });

  /// Current status.
  final FoodDiaryStatus status;

  /// Loaded FoodDiaryEntries.
  final List<FoodDiaryEntry> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  FoodDiaryState copyWith({
    FoodDiaryStatus? status,
    List<FoodDiaryEntry>? items,
    String? errorMessage,
  }) =>
      FoodDiaryState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
