import 'package:glcore/glcore.dart';

import '../entities/food_catalog_item.dart';
import '../repositories/food_catalogue_repository.dart';

/// Loads the list of FoodCatalogItems.
class GetFoodCatalogItems extends UseCase<List<FoodCatalogItem>, NoParams> {
  /// Creates the use case.
  GetFoodCatalogItems(this._repository);

  final FoodCatalogueRepository _repository;

  @override
  Future<List<FoodCatalogItem>> call(NoParams params) =>
      _repository.getFoodCatalogItems();
}
