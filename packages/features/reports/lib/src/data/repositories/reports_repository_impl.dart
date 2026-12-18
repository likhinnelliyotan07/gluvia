import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/health_report.dart';
import '../../domain/repositories/reports_repository.dart';
import '../datasources/reports_local_datasource.dart';
import '../datasources/reports_remote_datasource.dart';
import '../models/health_report_model.dart';

/// Implementation of [ReportsRepository].
class ReportsRepositoryImpl implements ReportsRepository {
  /// Creates the repository.
  ReportsRepositoryImpl({
    required ReportsRemoteDatasource remote,
    ReportsLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final ReportsRemoteDatasource _remote;
  final ReportsLocalDatasource? _local;

  @override
  Future<List<HealthReport>> getReports() async {
    try {
      final models = await _remote.fetchReports();
      await _local?.cacheReports(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached =
          await _local?.cachedReports() ?? const <HealthReportModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> exportReport(HealthReport healthReport) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote.exportReport(HealthReportModel.fromEntity(healthReport));
  }
}
