import 'package:glcore/glcore.dart';

import '../entities/health_metric.dart';
import '../repositories/health_tracking_repository.dart';

/// RecordHealthMetric.
class RecordHealthMetric extends UseCase<void, HealthMetric> {
  /// Creates the use case.
  RecordHealthMetric(this._repository);

  final HealthTrackingRepository _repository;

  @override
  Future<void> call(HealthMetric params) =>
      _repository.recordHealthMetric(params);
}
