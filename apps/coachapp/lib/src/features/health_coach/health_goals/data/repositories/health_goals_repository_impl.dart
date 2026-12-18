import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/health_goal.dart';
import '../../domain/repositories/health_goals_repository.dart';
import '../datasources/health_goals_remote_datasource.dart';

/// Implementation of [HealthGoalsRepository].
class HealthGoalsRepositoryImpl implements HealthGoalsRepository {
  /// Creates the repository.
  HealthGoalsRepositoryImpl({required HealthGoalsRemoteDatasource remote})
      : _remote = remote;

  final HealthGoalsRemoteDatasource _remote;

  @override
  Future<List<HealthGoal>> getHealthGoals() async {
    try {
      final models = await _remote.fetchHealthGoals();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveHealthGoal(HealthGoal healthGoal) async {
    // TODO(data): persist through the remote backend.
  }
}
