import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/daily_metric.dart';
import '../../domain/repositories/health_tracking_repository.dart';
import 'health_tracking_state.dart';

/// View model for weight, water and activity tracking.
class HealthTrackingCubit extends Cubit<HealthTrackingState> {
  /// Creates the cubit.
  HealthTrackingCubit({required HealthTrackingRepository repository})
      : _repository = repository,
        super(const HealthTrackingState());

  final HealthTrackingRepository _repository;

  DateTime _today() => DateTime.now();

  /// Loads recent metrics.
  Future<void> load() async {
    emit(
      state.copyWith(
        status: HealthTrackingStatus.loading,
        errorMessage: null,
      ),
    );
    try {
      final snapshot = await _repository.getRecentMetrics();
      emit(
        state.copyWith(
          status: HealthTrackingStatus.success,
          snapshot: snapshot,
        ),
      );
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: HealthTrackingStatus.failure,
          errorMessage: error.message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: HealthTrackingStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Logs [ml] of water for today.
  Future<void> logWater(double ml) => _save(
        MetricType.waterMl,
        ml,
        adjust: (current) => (current ?? 0) + ml,
      );

  /// Removes [ml] of water from today's total (not below zero).
  Future<void> removeWater(double ml) => _save(
        MetricType.waterMl,
        ml,
        adjust: (current) => ((current ?? 0) - ml).clamp(0, double.infinity),
      );

  /// Sets today's water total to [glasses] glasses.
  Future<void> setWaterGlasses(int glasses) => _save(
        MetricType.waterMl,
        glasses * HealthTrackingState.mlPerGlass,
        adjust: (_) => glasses * HealthTrackingState.mlPerGlass,
      );

  /// Logs today's weight in kilograms.
  Future<void> logWeight(double kg) =>
      _save(MetricType.weightKg, kg, adjust: (_) => kg);

  /// Logs today's activity.
  Future<void> logActivity({double? minutes, double? steps}) async {
    if (minutes != null) {
      await _save(
        MetricType.activityMinutes,
        minutes,
        adjust: (current) => (current ?? 0) + minutes,
      );
    }
    if (steps != null) {
      await _save(
        MetricType.steps,
        steps,
        adjust: (current) => (current ?? 0) + steps,
      );
    }
  }

  Future<void> _save(
    MetricType type,
    double value, {
    required double Function(double? current) adjust,
  }) async {
    final today = _today();
    final current = state.snapshot.todayValue(type);
    final next = adjust(current);
    emit(
      state.copyWith(
        status: HealthTrackingStatus.saving,
        savingType: type,
        errorMessage: null,
      ),
    );
    try {
      await _repository.upsertDailyMetric(
        type: type,
        date: today,
        value: next,
      );
      final updated = <DailyMetric>[
        DailyMetric(type: type, date: today, value: next),
        ...state.snapshot.metrics.where(
          (metric) => !(metric.type == type &&
              metric.date.year == today.year &&
              metric.date.month == today.month &&
              metric.date.day == today.day),
        ),
      ];
      emit(
        state.copyWith(
          status: HealthTrackingStatus.success,
          snapshot: DailyMetricsSnapshot(metrics: updated),
          savingType: null,
        ),
      );
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: HealthTrackingStatus.success,
          savingType: null,
          errorMessage: error.message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: HealthTrackingStatus.success,
          savingType: null,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
