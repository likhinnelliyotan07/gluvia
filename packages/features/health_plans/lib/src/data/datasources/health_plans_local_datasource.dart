import '../models/health_plan_model.dart';

/// Local cache contract for the health_plans feature.
abstract class HealthPlansLocalDatasource {
  /// Reads cached HealthPlans.
  Future<List<HealthPlanModel>> cachedHealthPlans();

  /// Caches a list of HealthPlans.
  Future<void> cacheHealthPlans(List<HealthPlanModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class HealthPlansLocalDatasourceImpl implements HealthPlansLocalDatasource {
  final Map<String, HealthPlanModel> _cache = <String, HealthPlanModel>{};

  @override
  Future<List<HealthPlanModel>> cachedHealthPlans() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheHealthPlans(List<HealthPlanModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}
