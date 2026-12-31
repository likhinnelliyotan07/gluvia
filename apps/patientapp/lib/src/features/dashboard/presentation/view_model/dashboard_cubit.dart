import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/dashboard_metric.dart';
import '../../domain/entities/patient_home_summary.dart';
import '../../domain/repositories/dashboard_repository.dart';
import 'dashboard_state.dart';

/// View model for the patient home / dashboard feature.
class DashboardCubit extends Cubit<DashboardState> {
  /// Creates the cubit.
  DashboardCubit({required DashboardRepository repository})
      : _repository = repository,
        super(const DashboardState());

  final DashboardRepository _repository;

  /// Loads the patient home summary from Supabase.
  Future<void> load() async {
    emit(state.copyWith(status: DashboardStatus.loading, errorMessage: null));
    try {
      final summary = await _repository.getPatientHomeSummary();
      emit(
        state.copyWith(
          status: DashboardStatus.success,
          summary: summary,
          isMutating: false,
          errorMessage: null,
        ),
      );
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: DashboardStatus.failure,
          isMutating: false,
          errorMessage: error.message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: DashboardStatus.failure,
          isMutating: false,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Adds a food entry and reloads exact totals.
  Future<void> addDietLog({
    required FoodItem food,
    required String mealType,
    required double servings,
  }) =>
      _mutate(
        () => _repository.addDietLog(
          food: food,
          mealType: mealType,
          servings: servings,
        ),
      );

  /// Deletes a food entry and reloads exact totals.
  Future<void> deleteDietLog(String logId) =>
      _mutate(() => _repository.deleteDietLog(logId));

  /// Updates current & target weight and recalculates daily targets.
  Future<void> updateWeightTarget({
    required double weightKg,
    required double targetWeightKg,
    required String activityLevel,
  }) =>
      _mutate(
        () => _repository.updateWeightTarget(
          weightKg: weightKg,
          targetWeightKg: targetWeightKg,
          activityLevel: activityLevel,
        ),
      );

  /// Logs a blood glucose reading and reloads latest reading.
  Future<void> logGlucoseReading({
    required double valueMgDl,
    required String readingType,
  }) =>
      _mutate(
        () => _repository.logGlucoseReading(
          valueMgDl: valueMgDl,
          readingType: readingType,
        ),
      );

  /// Legacy refresh method.
  Future<void> refreshDashboardMetrics(DashboardMetric dashboardMetric) =>
      _repository.refreshDashboardMetrics(dashboardMetric);

  Future<void> _mutate(Future<void> Function() action) async {
    emit(state.copyWith(isMutating: true, errorMessage: null));
    try {
      await action();
      final summary = await _repository.getPatientHomeSummary();
      emit(
        state.copyWith(
          status: DashboardStatus.success,
          summary: summary,
          isMutating: false,
          errorMessage: null,
        ),
      );
    } on Failure catch (error) {
      emit(
        state.copyWith(
          isMutating: false,
          errorMessage: error.message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isMutating: false,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
