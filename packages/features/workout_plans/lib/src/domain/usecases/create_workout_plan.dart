import 'package:glcore/glcore.dart';

import '../entities/workout_plan.dart';
import '../repositories/workout_plans_repository.dart';

/// CreateWorkoutPlan.
class CreateWorkoutPlan extends UseCase<void, WorkoutPlan> {
  /// Creates the use case.
  CreateWorkoutPlan(this._repository);

  final WorkoutPlansRepository _repository;

  @override
  Future<void> call(WorkoutPlan params) =>
      _repository.createWorkoutPlan(params);
}
