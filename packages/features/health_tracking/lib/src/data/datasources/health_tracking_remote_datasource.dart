import '../models/health_metric_model.dart';

/// Remote data source contract for the health_tracking feature.
abstract class HealthTrackingRemoteDatasource {
  /// Fetches the remote list of HealthMetrics.
  Future<List<HealthMetricModel>> fetchHealthMetrics();

  /// RecordHealthMetric remotely.
  Future<void> recordHealthMetric(HealthMetricModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class HealthTrackingRemoteDatasourceImpl
    implements HealthTrackingRemoteDatasource {
  /// Creates the datasource.
  const HealthTrackingRemoteDatasourceImpl();

  @override
  Future<List<HealthMetricModel>> fetchHealthMetrics() async {
    // TODO(data): fetch from the remote backend.
    return const <HealthMetricModel>[];
  }

  @override
  Future<void> recordHealthMetric(HealthMetricModel model) async {
    // TODO(data): persist to the remote backend.
  }
}
