import '../entities/dashboard_metric.dart';
import '../entities/patient_home_summary.dart';

/// Contract for the dashboard / patient home repository.
abstract class DashboardRepository {
  /// Loads legacy dashboard metrics.
  Future<List<DashboardMetric>> getDashboardMetrics();

  /// Refreshes legacy dashboard metrics.
  Future<void> refreshDashboardMetrics(DashboardMetric dashboardMetric);

  /// Loads the exact patient home summary from Supabase.
  Future<PatientHomeSummary> getPatientHomeSummary();

  /// Logs a food entry into `public.diet_logs`.
  Future<void> addDietLog({
    required FoodItem food,
    required String mealType,
    required double servings,
  });

  /// Deletes a logged food entry.
  Future<void> deleteDietLog(String logId);

  /// Updates weight, target weight, and activity level.
  Future<void> updateWeightTarget({
    required double weightKg,
    required double targetWeightKg,
    required String activityLevel,
  });

  /// Logs a blood glucose reading.
  Future<void> logGlucoseReading({
    required double valueMgDl,
    required String readingType,
  });
}
