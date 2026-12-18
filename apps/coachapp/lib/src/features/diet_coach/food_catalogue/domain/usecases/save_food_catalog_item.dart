import 'package:glcore/glcore.dart';

import '../entities/food_catalog_item.dart';
import '../repositories/food_catalogue_repository.dart';

/// SaveFoodCatalogItem use case for a single foodCatalogItem.
class SaveFoodCatalogItem extends UseCase<void, FoodCatalogItem> {
  /// Creates the use case.
  SaveFoodCatalogItem(this._repository);

  final FoodCatalogueRepository _repository;

  @override
  Future<void> call(FoodCatalogItem params) =>
      _repository.saveFoodCatalogItem(params);
}
