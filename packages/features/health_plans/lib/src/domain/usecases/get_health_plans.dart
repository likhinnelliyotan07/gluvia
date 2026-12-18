import 'package:glcore/glcore.dart';

import '../entities/health_plan.dart';
import '../repositories/health_plans_repository.dart';

/// Loads the list of HealthPlans.
class GetHealthPlans extends UseCase<List<HealthPlan>, NoParams> {
  /// Creates the use case.
  GetHealthPlans(this._repository);

  final HealthPlansRepository _repository;

  @override
  Future<List<HealthPlan>> call(NoParams params) =>
      _repository.getHealthPlans();
}
