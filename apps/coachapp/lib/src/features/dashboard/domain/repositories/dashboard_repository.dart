import '../entities/dashboard_metric.dart';

/// Contract for the dashboard repository.
abstract class DashboardRepository {
  /// Loads the available DashboardMetrics.
  Future<List<DashboardMetric>> getDashboardMetrics();

  /// RefreshDashboardMetrics.
  Future<void> refreshDashboardMetrics(DashboardMetric dashboardMetric);
}
