import 'package:glcore/glcore.dart';

import '../entities/workout_plan.dart';
import '../repositories/workout_plans_repository.dart';

/// Loads the list of WorkoutPlans.
class GetWorkoutPlans extends UseCase<List<WorkoutPlan>, NoParams> {
  /// Creates the use case.
  GetWorkoutPlans(this._repository);

  final WorkoutPlansRepository _repository;

  @override
  Future<List<WorkoutPlan>> call(NoParams params) =>
      _repository.getWorkoutPlans();
}
