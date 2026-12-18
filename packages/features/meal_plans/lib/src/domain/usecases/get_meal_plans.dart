import 'package:glcore/glcore.dart';

import '../entities/meal_plan.dart';
import '../repositories/meal_plans_repository.dart';

/// Loads the list of MealPlans.
class GetMealPlans extends UseCase<List<MealPlan>, NoParams> {
  /// Creates the use case.
  GetMealPlans(this._repository);

  final MealPlansRepository _repository;

  @override
  Future<List<MealPlan>> call(NoParams params) => _repository.getMealPlans();
}
