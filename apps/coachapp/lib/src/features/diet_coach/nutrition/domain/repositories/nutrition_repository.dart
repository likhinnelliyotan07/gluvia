import '../entities/nutrition_summary.dart';

/// Contract for the nutrition repository.
abstract class NutritionRepository {
  /// Loads the available NutritionSummaries.
  Future<List<NutritionSummary>> getNutritionSummaries();

  /// SaveNutritionSummary.
  Future<void> saveNutritionSummary(NutritionSummary nutritionSummary);
}
