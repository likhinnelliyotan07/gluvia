import '../models/meal_plan_model.dart';

/// Remote data source contract for the meal_plans feature.
abstract class MealPlansRemoteDatasource {
  /// Fetches the remote list of MealPlans.
  Future<List<MealPlanModel>> fetchMealPlans();

  /// CreateMealPlan remotely.
  Future<void> createMealPlan(MealPlanModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class MealPlansRemoteDatasourceImpl implements MealPlansRemoteDatasource {
  /// Creates the datasource.
  const MealPlansRemoteDatasourceImpl();

  @override
  Future<List<MealPlanModel>> fetchMealPlans() async {
    // TODO(data): fetch from the remote backend.
    return const <MealPlanModel>[];
  }

  @override
  Future<void> createMealPlan(MealPlanModel model) async {
    // TODO(data): persist to the remote backend.
  }
}
