import '../models/health_metric_model.dart';

/// Local cache contract for the health_tracking feature.
abstract class HealthTrackingLocalDatasource {
  /// Reads cached HealthMetrics.
  Future<List<HealthMetricModel>> cachedHealthMetrics();

  /// Caches a list of HealthMetrics.
  Future<void> cacheHealthMetrics(List<HealthMetricModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class HealthTrackingLocalDatasourceImpl
    implements HealthTrackingLocalDatasource {
  final Map<String, HealthMetricModel> _cache = <String, HealthMetricModel>{};

  @override
  Future<List<HealthMetricModel>> cachedHealthMetrics() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheHealthMetrics(List<HealthMetricModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}
