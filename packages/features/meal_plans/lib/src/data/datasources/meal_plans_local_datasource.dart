import '../models/meal_plan_model.dart';

/// Local cache contract for the meal_plans feature.
abstract class MealPlansLocalDatasource {
  /// Reads cached MealPlans.
  Future<List<MealPlanModel>> cachedMealPlans();

  /// Caches a list of MealPlans.
  Future<void> cacheMealPlans(List<MealPlanModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class MealPlansLocalDatasourceImpl implements MealPlansLocalDatasource {
  final Map<String, MealPlanModel> _cache = <String, MealPlanModel>{};

  @override
  Future<List<MealPlanModel>> cachedMealPlans() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheMealPlans(List<MealPlanModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}
