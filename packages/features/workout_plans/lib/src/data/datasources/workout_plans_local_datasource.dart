import '../models/workout_plan_model.dart';

/// Local cache contract for the workout_plans feature.
abstract class WorkoutPlansLocalDatasource {
  /// Reads cached WorkoutPlans.
  Future<List<WorkoutPlanModel>> cachedWorkoutPlans();

  /// Caches a list of WorkoutPlans.
  Future<void> cacheWorkoutPlans(List<WorkoutPlanModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class WorkoutPlansLocalDatasourceImpl implements WorkoutPlansLocalDatasource {
  final Map<String, WorkoutPlanModel> _cache = <String, WorkoutPlanModel>{};

  @override
  Future<List<WorkoutPlanModel>> cachedWorkoutPlans() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheWorkoutPlans(List<WorkoutPlanModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}
