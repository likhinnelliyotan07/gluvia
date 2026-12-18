import '../entities/health_plan.dart';

/// Contract for the health_plans repository.
abstract class HealthPlansRepository {
  /// Loads the available HealthPlans.
  Future<List<HealthPlan>> getHealthPlans();

  /// CreateHealthPlan.
  Future<void> createHealthPlan(HealthPlan healthPlan);
}
