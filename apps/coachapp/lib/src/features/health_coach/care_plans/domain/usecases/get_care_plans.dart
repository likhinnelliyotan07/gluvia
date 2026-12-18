import 'package:glcore/glcore.dart';

import '../entities/care_plan.dart';
import '../repositories/care_plans_repository.dart';

/// Loads the list of CarePlans.
class GetCarePlans extends UseCase<List<CarePlan>, NoParams> {
  /// Creates the use case.
  GetCarePlans(this._repository);

  final CarePlansRepository _repository;

  @override
  Future<List<CarePlan>> call(NoParams params) => _repository.getCarePlans();
}
