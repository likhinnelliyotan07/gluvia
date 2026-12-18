import 'package:glcore/glcore.dart';

import '../entities/health_plan.dart';
import '../repositories/health_plans_repository.dart';

/// CreateHealthPlan.
class CreateHealthPlan extends UseCase<void, HealthPlan> {
  /// Creates the use case.
  CreateHealthPlan(this._repository);

  final HealthPlansRepository _repository;

  @override
  Future<void> call(HealthPlan params) => _repository.createHealthPlan(params);
}
