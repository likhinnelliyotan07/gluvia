import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/dashboard_metric.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_datasource.dart';

/// Implementation of [DashboardRepository].
class DashboardRepositoryImpl implements DashboardRepository {
  /// Creates the repository.
  DashboardRepositoryImpl({required DashboardRemoteDatasource remote})
      : _remote = remote;

  final DashboardRemoteDatasource _remote;

  @override
  Future<List<DashboardMetric>> getDashboardMetrics() async {
    try {
      final models = await _remote.fetchDashboardMetrics();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> refreshDashboardMetrics(DashboardMetric dashboardMetric) async {
    // TODO(data): persist through the remote backend.
  }
}
