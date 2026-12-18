import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/health_metric.dart';
import '../../domain/repositories/health_tracking_repository.dart';
import '../datasources/health_tracking_local_datasource.dart';
import '../datasources/health_tracking_remote_datasource.dart';
import '../models/health_metric_model.dart';

/// Implementation of [HealthTrackingRepository].
class HealthTrackingRepositoryImpl implements HealthTrackingRepository {
  /// Creates the repository.
  HealthTrackingRepositoryImpl({
    required HealthTrackingRemoteDatasource remote,
    HealthTrackingLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final HealthTrackingRemoteDatasource _remote;
  final HealthTrackingLocalDatasource? _local;

  @override
  Future<List<HealthMetric>> getHealthMetrics() async {
    try {
      final models = await _remote.fetchHealthMetrics();
      await _local?.cacheHealthMetrics(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached =
          await _local?.cachedHealthMetrics() ?? const <HealthMetricModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> recordHealthMetric(HealthMetric healthMetric) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote
        .recordHealthMetric(HealthMetricModel.fromEntity(healthMetric));
  }
}
