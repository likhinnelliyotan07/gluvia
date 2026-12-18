import '../models/health_report_model.dart';

/// Local cache contract for the reports feature.
abstract class ReportsLocalDatasource {
  /// Reads cached Reports.
  Future<List<HealthReportModel>> cachedReports();

  /// Caches a list of Reports.
  Future<void> cacheReports(List<HealthReportModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class ReportsLocalDatasourceImpl implements ReportsLocalDatasource {
  final Map<String, HealthReportModel> _cache = <String, HealthReportModel>{};

  @override
  Future<List<HealthReportModel>> cachedReports() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheReports(List<HealthReportModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}
