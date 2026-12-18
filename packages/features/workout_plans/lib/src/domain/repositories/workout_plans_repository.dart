import '../entities/workout_plan.dart';

/// Contract for the workout_plans repository.
abstract class WorkoutPlansRepository {
  /// Loads the available WorkoutPlans.
  Future<List<WorkoutPlan>> getWorkoutPlans();

  /// CreateWorkoutPlan.
  Future<void> createWorkoutPlan(WorkoutPlan workoutPlan);
}
