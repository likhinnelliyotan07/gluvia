import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/workout_plan.dart';
import '../../domain/repositories/workout_plans_repository.dart';
import 'workout_plans_state.dart';

/// View model for the workout_plans feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class WorkoutPlansCubit extends Cubit<WorkoutPlansState> {
  /// Creates the cubit.
  WorkoutPlansCubit({required WorkoutPlansRepository repository})
      : _repository = repository,
        super(const WorkoutPlansState());

  final WorkoutPlansRepository _repository;

  /// Loads the available WorkoutPlans.
  Future<void> load() async {
    emit(state.copyWith(status: WorkoutPlansStatus.loading));
    try {
      final items = await _repository.getWorkoutPlans();
      emit(state.copyWith(status: WorkoutPlansStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: WorkoutPlansStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// CreateWorkoutPlan.
  Future<void> createWorkoutPlan(WorkoutPlan workoutPlan) async {
    // TODO(workout_plans): emit progress states and reload after mutation.
    await _repository.createWorkoutPlan(workoutPlan);
  }
}
