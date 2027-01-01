import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/daily_metric.dart';
import '../../domain/repositories/health_tracking_repository.dart';
import '../datasources/health_tracking_remote_datasource.dart';

/// Implementation of [HealthTrackingRepository].
class HealthTrackingRepositoryImpl implements HealthTrackingRepository {
  /// Creates the repository.
  HealthTrackingRepositoryImpl({required HealthTrackingRemoteDatasource remote})
      : _remote = remote;

  final HealthTrackingRemoteDatasource _remote;

  @override
  Future<DailyMetricsSnapshot> getRecentMetrics({int days = 30}) async {
    try {
      final rows = await _remote.fetchMetrics();
      final cutoff = DateTime.now().subtract(Duration(days: days));
      final metrics = <DailyMetric>[];
      for (final row in rows) {
        final type = MetricType.fromWireName(row['metric_type'] as String?);
        final date = DateTime.tryParse(
          (row['metric_date'] as String?) ?? '',
        );
        final value = (row['value'] as num?)?.toDouble();
        if (type == null || date == null || value == null) {
          continue;
        }
        if (!date.toLocal().isBefore(
              DateTime(cutoff.year, cutoff.month, cutoff.day),
            )) {
          metrics.add(
            DailyMetric(type: type, date: date.toLocal(), value: value),
          );
        }
      }
      return DailyMetricsSnapshot(metrics: metrics);
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> upsertDailyMetric({
    required MetricType type,
    required DateTime date,
    required double value,
  }) async {
    final patientId = _remote.currentUserId;
    if (patientId == null) {
      throw const NetworkFailure(message: 'Sign in to track your metrics.');
    }
    try {
      await _remote.upsertMetric(
        patientId: patientId,
        type: type,
        date: date,
        value: value,
      );
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }
}
