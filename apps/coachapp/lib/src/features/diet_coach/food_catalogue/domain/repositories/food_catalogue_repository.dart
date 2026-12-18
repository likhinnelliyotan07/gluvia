import '../entities/food_catalog_item.dart';

/// Contract for the food_catalogue repository.
abstract class FoodCatalogueRepository {
  /// Loads the available FoodCatalogItems.
  Future<List<FoodCatalogItem>> getFoodCatalogItems();

  /// SaveFoodCatalogItem.
  Future<void> saveFoodCatalogItem(FoodCatalogItem foodCatalogItem);
}
