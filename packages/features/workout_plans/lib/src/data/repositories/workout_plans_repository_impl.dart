import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/workout_plan.dart';
import '../../domain/repositories/workout_plans_repository.dart';
import '../datasources/workout_plans_local_datasource.dart';
import '../datasources/workout_plans_remote_datasource.dart';
import '../models/workout_plan_model.dart';

/// Implementation of [WorkoutPlansRepository].
class WorkoutPlansRepositoryImpl implements WorkoutPlansRepository {
  /// Creates the repository.
  WorkoutPlansRepositoryImpl({
    required WorkoutPlansRemoteDatasource remote,
    WorkoutPlansLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final WorkoutPlansRemoteDatasource _remote;
  final WorkoutPlansLocalDatasource? _local;

  @override
  Future<List<WorkoutPlan>> getWorkoutPlans() async {
    try {
      final models = await _remote.fetchWorkoutPlans();
      await _local?.cacheWorkoutPlans(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached =
          await _local?.cachedWorkoutPlans() ?? const <WorkoutPlanModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> createWorkoutPlan(WorkoutPlan workoutPlan) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote.createWorkoutPlan(WorkoutPlanModel.fromEntity(workoutPlan));
  }
}
