import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/food_catalog_item.dart';
import '../../domain/repositories/food_catalogue_repository.dart';
import '../datasources/food_catalogue_remote_datasource.dart';

/// Implementation of [FoodCatalogueRepository].
class FoodCatalogueRepositoryImpl implements FoodCatalogueRepository {
  /// Creates the repository.
  FoodCatalogueRepositoryImpl({required FoodCatalogueRemoteDatasource remote})
      : _remote = remote;

  final FoodCatalogueRemoteDatasource _remote;

  @override
  Future<List<FoodCatalogItem>> getFoodCatalogItems() async {
    try {
      final models = await _remote.fetchFoodCatalogItems();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveFoodCatalogItem(FoodCatalogItem foodCatalogItem) async {
    // TODO(data): persist through the remote backend.
  }
}
