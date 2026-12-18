import '../models/food_diary_entry_model.dart';

/// Remote data source contract for the food_diary feature.
abstract class FoodDiaryRemoteDatasource {
  /// Fetches the remote list of FoodDiaryEntries.
  Future<List<FoodDiaryEntryModel>> fetchFoodDiaryEntries();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class FoodDiaryRemoteDatasourceImpl implements FoodDiaryRemoteDatasource {
  /// Creates the datasource.
  const FoodDiaryRemoteDatasourceImpl();

  @override
  Future<List<FoodDiaryEntryModel>> fetchFoodDiaryEntries() async {
    // TODO(data): fetch from the remote backend.
    return const <FoodDiaryEntryModel>[];
  }
}
