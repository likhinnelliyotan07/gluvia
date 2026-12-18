import 'package:glcore/glcore.dart';

import '../entities/health_goal.dart';
import '../repositories/health_goals_repository.dart';

/// Loads the list of HealthGoals.
class GetHealthGoals extends UseCase<List<HealthGoal>, NoParams> {
  /// Creates the use case.
  GetHealthGoals(this._repository);

  final HealthGoalsRepository _repository;

  @override
  Future<List<HealthGoal>> call(NoParams params) =>
      _repository.getHealthGoals();
}
