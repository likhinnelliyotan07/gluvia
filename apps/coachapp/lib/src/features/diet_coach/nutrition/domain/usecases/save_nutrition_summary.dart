import 'package:glcore/glcore.dart';

import '../entities/nutrition_summary.dart';
import '../repositories/nutrition_repository.dart';

/// SaveNutritionSummary use case for a single nutritionSummary.
class SaveNutritionSummary extends UseCase<void, NutritionSummary> {
  /// Creates the use case.
  SaveNutritionSummary(this._repository);

  final NutritionRepository _repository;

  @override
  Future<void> call(NutritionSummary params) =>
      _repository.saveNutritionSummary(params);
}
