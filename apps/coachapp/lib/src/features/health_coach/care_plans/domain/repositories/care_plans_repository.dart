import '../entities/care_plan.dart';

/// Contract for the care_plans repository.
abstract class CarePlansRepository {
  /// Loads the available CarePlans.
  Future<List<CarePlan>> getCarePlans();

  /// SaveCarePlan.
  Future<void> saveCarePlan(CarePlan carePlan);
}
