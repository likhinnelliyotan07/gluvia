import '../models/workout_plan_model.dart';

/// Remote data source contract for the workout_plans feature.
abstract class WorkoutPlansRemoteDatasource {
  /// Fetches the remote list of WorkoutPlans.
  Future<List<WorkoutPlanModel>> fetchWorkoutPlans();

  /// CreateWorkoutPlan remotely.
  Future<void> createWorkoutPlan(WorkoutPlanModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class WorkoutPlansRemoteDatasourceImpl implements WorkoutPlansRemoteDatasource {
  /// Creates the datasource.
  const WorkoutPlansRemoteDatasourceImpl();

  @override
  Future<List<WorkoutPlanModel>> fetchWorkoutPlans() async {
    // TODO(data): fetch from the remote backend.
    return const <WorkoutPlanModel>[];
  }

  @override
  Future<void> createWorkoutPlan(WorkoutPlanModel model) async {
    // TODO(data): persist to the remote backend.
  }
}
