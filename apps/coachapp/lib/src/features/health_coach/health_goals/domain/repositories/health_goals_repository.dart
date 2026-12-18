import '../entities/health_goal.dart';

/// Contract for the health_goals repository.
abstract class HealthGoalsRepository {
  /// Loads the available HealthGoals.
  Future<List<HealthGoal>> getHealthGoals();

  /// SaveHealthGoal.
  Future<void> saveHealthGoal(HealthGoal healthGoal);
}
