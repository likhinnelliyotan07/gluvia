import 'package:glcore/glcore.dart';

import '../entities/dashboard_metric.dart';
import '../repositories/dashboard_repository.dart';

/// Loads the list of DashboardMetrics.
class GetDashboardMetrics extends UseCase<List<DashboardMetric>, NoParams> {
  /// Creates the use case.
  GetDashboardMetrics(this._repository);

  final DashboardRepository _repository;

  @override
  Future<List<DashboardMetric>> call(NoParams params) =>
      _repository.getDashboardMetrics();
}
