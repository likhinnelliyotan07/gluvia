import '../entities/meal_plan.dart';

/// Contract for the meal_plans repository.
abstract class MealPlansRepository {
  /// Loads the available MealPlans.
  Future<List<MealPlan>> getMealPlans();

  /// CreateMealPlan.
  Future<void> createMealPlan(MealPlan mealPlan);
}
