import '../models/health_goal_model.dart';

/// Remote data source contract for the health_goals feature.
abstract class HealthGoalsRemoteDatasource {
  /// Fetches the remote list of HealthGoals.
  Future<List<HealthGoalModel>> fetchHealthGoals();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class HealthGoalsRemoteDatasourceImpl implements HealthGoalsRemoteDatasource {
  /// Creates the datasource.
  const HealthGoalsRemoteDatasourceImpl();

  @override
  Future<List<HealthGoalModel>> fetchHealthGoals() async {
    // TODO(data): fetch from the remote backend.
    return const <HealthGoalModel>[];
  }
}
