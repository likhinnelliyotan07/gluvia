import '../models/nutrition_summary_model.dart';

/// Remote data source contract for the nutrition feature.
abstract class NutritionRemoteDatasource {
  /// Fetches the remote list of NutritionSummaries.
  Future<List<NutritionSummaryModel>> fetchNutritionSummaries();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class NutritionRemoteDatasourceImpl implements NutritionRemoteDatasource {
  /// Creates the datasource.
  const NutritionRemoteDatasourceImpl();

  @override
  Future<List<NutritionSummaryModel>> fetchNutritionSummaries() async {
    // TODO(data): fetch from the remote backend.
    return const <NutritionSummaryModel>[];
  }
}
