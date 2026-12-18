import '../entities/health_metric.dart';

/// Contract for the health_tracking repository.
abstract class HealthTrackingRepository {
  /// Loads the available HealthMetrics.
  Future<List<HealthMetric>> getHealthMetrics();

  /// RecordHealthMetric.
  Future<void> recordHealthMetric(HealthMetric healthMetric);
}
