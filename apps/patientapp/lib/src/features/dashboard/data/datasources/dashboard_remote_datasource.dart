import '../models/dashboard_metric_model.dart';

/// Remote data source contract for the dashboard feature.
abstract class DashboardRemoteDatasource {
  /// Fetches the remote list of DashboardMetrics.
  Future<List<DashboardMetricModel>> fetchDashboardMetrics();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class DashboardRemoteDatasourceImpl implements DashboardRemoteDatasource {
  /// Creates the datasource.
  const DashboardRemoteDatasourceImpl();

  @override
  Future<List<DashboardMetricModel>> fetchDashboardMetrics() async {
    // TODO(data): fetch from the remote backend.
    return const <DashboardMetricModel>[];
  }
}
