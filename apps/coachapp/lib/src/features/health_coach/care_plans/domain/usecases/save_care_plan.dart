import 'package:glcore/glcore.dart';

import '../entities/care_plan.dart';
import '../repositories/care_plans_repository.dart';

/// SaveCarePlan use case for a single carePlan.
class SaveCarePlan extends UseCase<void, CarePlan> {
  /// Creates the use case.
  SaveCarePlan(this._repository);

  final CarePlansRepository _repository;

  @override
  Future<void> call(CarePlan params) => _repository.saveCarePlan(params);
}
