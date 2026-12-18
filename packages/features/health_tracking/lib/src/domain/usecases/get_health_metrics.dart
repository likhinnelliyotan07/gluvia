import 'package:glcore/glcore.dart';

import '../entities/health_metric.dart';
import '../repositories/health_tracking_repository.dart';

/// Loads the list of HealthMetrics.
class GetHealthMetrics extends UseCase<List<HealthMetric>, NoParams> {
  /// Creates the use case.
  GetHealthMetrics(this._repository);

  final HealthTrackingRepository _repository;

  @override
  Future<List<HealthMetric>> call(NoParams params) =>
      _repository.getHealthMetrics();
}
