import 'package:equatable/equatable.dart';

import '../../domain/entities/food_catalog_item.dart';

/// View status for the food_catalogue feature.
enum FoodCatalogueStatus { initial, loading, success, failure }

/// View state for the food_catalogue feature.
class FoodCatalogueState extends Equatable {
  /// Creates the state.
  const FoodCatalogueState({
    this.status = FoodCatalogueStatus.initial,
    this.items = const <FoodCatalogItem>[],
    this.errorMessage,
  });

  /// Current status.
  final FoodCatalogueStatus status;

  /// Loaded FoodCatalogItems.
  final List<FoodCatalogItem> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  FoodCatalogueState copyWith({
    FoodCatalogueStatus? status,
    List<FoodCatalogItem>? items,
    String? errorMessage,
  }) =>
      FoodCatalogueState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
