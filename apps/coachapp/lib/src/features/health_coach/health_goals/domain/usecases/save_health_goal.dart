import 'package:glcore/glcore.dart';

import '../entities/health_goal.dart';
import '../repositories/health_goals_repository.dart';

/// SaveHealthGoal use case for a single healthGoal.
class SaveHealthGoal extends UseCase<void, HealthGoal> {
  /// Creates the use case.
  SaveHealthGoal(this._repository);

  final HealthGoalsRepository _repository;

  @override
  Future<void> call(HealthGoal params) => _repository.saveHealthGoal(params);
}
