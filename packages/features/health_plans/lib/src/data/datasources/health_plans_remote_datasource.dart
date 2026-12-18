import '../models/health_plan_model.dart';

/// Remote data source contract for the health_plans feature.
abstract class HealthPlansRemoteDatasource {
  /// Fetches the remote list of HealthPlans.
  Future<List<HealthPlanModel>> fetchHealthPlans();

  /// CreateHealthPlan remotely.
  Future<void> createHealthPlan(HealthPlanModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class HealthPlansRemoteDatasourceImpl implements HealthPlansRemoteDatasource {
  /// Creates the datasource.
  const HealthPlansRemoteDatasourceImpl();

  @override
  Future<List<HealthPlanModel>> fetchHealthPlans() async {
    // TODO(data): fetch from the remote backend.
    return const <HealthPlanModel>[];
  }

  @override
  Future<void> createHealthPlan(HealthPlanModel model) async {
    // TODO(data): persist to the remote backend.
  }
}
