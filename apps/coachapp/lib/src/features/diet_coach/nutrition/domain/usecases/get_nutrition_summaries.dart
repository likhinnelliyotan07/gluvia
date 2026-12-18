import 'package:glcore/glcore.dart';

import '../entities/nutrition_summary.dart';
import '../repositories/nutrition_repository.dart';

/// Loads the list of NutritionSummaries.
class GetNutritionSummaries extends UseCase<List<NutritionSummary>, NoParams> {
  /// Creates the use case.
  GetNutritionSummaries(this._repository);

  final NutritionRepository _repository;

  @override
  Future<List<NutritionSummary>> call(NoParams params) =>
      _repository.getNutritionSummaries();
}
