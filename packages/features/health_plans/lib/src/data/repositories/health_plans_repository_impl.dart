import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/health_plan.dart';
import '../../domain/repositories/health_plans_repository.dart';
import '../datasources/health_plans_local_datasource.dart';
import '../datasources/health_plans_remote_datasource.dart';
import '../models/health_plan_model.dart';

/// Implementation of [HealthPlansRepository].
class HealthPlansRepositoryImpl implements HealthPlansRepository {
  /// Creates the repository.
  HealthPlansRepositoryImpl({
    required HealthPlansRemoteDatasource remote,
    HealthPlansLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final HealthPlansRemoteDatasource _remote;
  final HealthPlansLocalDatasource? _local;

  @override
  Future<List<HealthPlan>> getHealthPlans() async {
    try {
      final models = await _remote.fetchHealthPlans();
      await _local?.cacheHealthPlans(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached =
          await _local?.cachedHealthPlans() ?? const <HealthPlanModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> createHealthPlan(HealthPlan healthPlan) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote.createHealthPlan(HealthPlanModel.fromEntity(healthPlan));
  }
}
