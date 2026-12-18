import 'package:glcore/glcore.dart';

import '../entities/dashboard_metric.dart';
import '../repositories/dashboard_repository.dart';

/// RefreshDashboardMetrics use case for a single dashboardMetric.
class RefreshDashboardMetrics extends UseCase<void, DashboardMetric> {
  /// Creates the use case.
  RefreshDashboardMetrics(this._repository);

  final DashboardRepository _repository;

  @override
  Future<void> call(DashboardMetric params) =>
      _repository.refreshDashboardMetrics(params);
}
