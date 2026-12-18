import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/food_catalog_item.dart';
import '../../domain/repositories/food_catalogue_repository.dart';
import 'food_catalogue_state.dart';

/// View model for the food_catalogue feature.
class FoodCatalogueCubit extends Cubit<FoodCatalogueState> {
  /// Creates the cubit.
  FoodCatalogueCubit({required FoodCatalogueRepository repository})
      : _repository = repository,
        super(const FoodCatalogueState());

  final FoodCatalogueRepository _repository;

  /// Loads the available FoodCatalogItems.
  Future<void> load() async {
    emit(state.copyWith(status: FoodCatalogueStatus.loading));
    try {
      final items = await _repository.getFoodCatalogItems();
      emit(state.copyWith(status: FoodCatalogueStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: FoodCatalogueStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveFoodCatalogItem.
  Future<void> saveFoodCatalogItem(FoodCatalogItem foodCatalogItem) async {
    // TODO(food_catalogue): emit progress states and reload after mutation.
    await _repository.saveFoodCatalogItem(foodCatalogItem);
  }
}
