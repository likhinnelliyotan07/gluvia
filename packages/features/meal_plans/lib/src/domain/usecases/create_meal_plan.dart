import 'package:glcore/glcore.dart';

import '../entities/meal_plan.dart';
import '../repositories/meal_plans_repository.dart';

/// CreateMealPlan.
class CreateMealPlan extends UseCase<void, MealPlan> {
  /// Creates the use case.
  CreateMealPlan(this._repository);

  final MealPlansRepository _repository;

  @override
  Future<void> call(MealPlan params) => _repository.createMealPlan(params);
}
