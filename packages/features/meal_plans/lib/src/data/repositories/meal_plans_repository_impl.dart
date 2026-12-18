import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/meal_plan.dart';
import '../../domain/repositories/meal_plans_repository.dart';
import '../datasources/meal_plans_local_datasource.dart';
import '../datasources/meal_plans_remote_datasource.dart';
import '../models/meal_plan_model.dart';

/// Implementation of [MealPlansRepository].
class MealPlansRepositoryImpl implements MealPlansRepository {
  /// Creates the repository.
  MealPlansRepositoryImpl({
    required MealPlansRemoteDatasource remote,
    MealPlansLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final MealPlansRemoteDatasource _remote;
  final MealPlansLocalDatasource? _local;

  @override
  Future<List<MealPlan>> getMealPlans() async {
    try {
      final models = await _remote.fetchMealPlans();
      await _local?.cacheMealPlans(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached = await _local?.cachedMealPlans() ?? const <MealPlanModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> createMealPlan(MealPlan mealPlan) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote.createMealPlan(MealPlanModel.fromEntity(mealPlan));
  }
}
