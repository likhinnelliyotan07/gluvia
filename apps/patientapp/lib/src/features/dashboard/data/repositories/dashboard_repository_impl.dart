import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/dashboard_metric.dart';
import '../../domain/entities/patient_home_summary.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_datasource.dart';

/// Implementation of [DashboardRepository].
class DashboardRepositoryImpl implements DashboardRepository {
  /// Creates the repository.
  DashboardRepositoryImpl({required DashboardRemoteDatasource remote})
      : _remote = remote;

  final DashboardRemoteDatasource _remote;

  @override
  Future<List<DashboardMetric>> getDashboardMetrics() async {
    try {
      final models = await _remote.fetchDashboardMetrics();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> refreshDashboardMetrics(DashboardMetric dashboardMetric) async {}

  @override
  Future<PatientHomeSummary> getPatientHomeSummary() =>
      _guard(() => _remote.fetchPatientHomeSummary());

  @override
  Future<void> addDietLog({
    required FoodItem food,
    required String mealType,
    required double servings,
  }) =>
      _guard(
        () => _remote.addDietLog(
          food: food,
          mealType: mealType,
          servings: servings,
        ),
      );

  @override
  Future<void> deleteDietLog(String logId) =>
      _guard(() => _remote.deleteDietLog(logId));

  @override
  Future<void> updateWeightTarget({
    required double weightKg,
    required double targetWeightKg,
    required String activityLevel,
  }) =>
      _guard(
        () => _remote.updateWeightTarget(
          weightKg: weightKg,
          targetWeightKg: targetWeightKg,
          activityLevel: activityLevel,
        ),
      );

  @override
  Future<void> logGlucoseReading({
    required double valueMgDl,
    required String readingType,
  }) =>
      _guard(
        () => _remote.logGlucoseReading(
          valueMgDl: valueMgDl,
          readingType: readingType,
        ),
      );

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }
}
