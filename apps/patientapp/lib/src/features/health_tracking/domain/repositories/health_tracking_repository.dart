import '../entities/daily_metric.dart';

/// Contract for the health tracking repository.
abstract class HealthTrackingRepository {
  /// Loads the patient's recent metrics (latest first).
  Future<DailyMetricsSnapshot> getRecentMetrics({int days = 30});

  /// Upserts the value of [type] for [date].
  Future<void> upsertDailyMetric({
    required MetricType type,
    required DateTime date,
    required double value,
  });
}
