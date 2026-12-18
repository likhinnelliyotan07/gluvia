import '../models/food_catalog_item_model.dart';

/// Remote data source contract for the food_catalogue feature.
abstract class FoodCatalogueRemoteDatasource {
  /// Fetches the remote list of FoodCatalogItems.
  Future<List<FoodCatalogItemModel>> fetchFoodCatalogItems();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class FoodCatalogueRemoteDatasourceImpl
    implements FoodCatalogueRemoteDatasource {
  /// Creates the datasource.
  const FoodCatalogueRemoteDatasourceImpl();

  @override
  Future<List<FoodCatalogItemModel>> fetchFoodCatalogItems() async {
    // TODO(data): fetch from the remote backend.
    return const <FoodCatalogItemModel>[];
  }
}
