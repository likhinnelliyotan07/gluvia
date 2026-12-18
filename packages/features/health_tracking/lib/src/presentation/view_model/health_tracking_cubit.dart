import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/health_metric.dart';
import '../../domain/repositories/health_tracking_repository.dart';
import 'health_tracking_state.dart';

/// View model for the health_tracking feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class HealthTrackingCubit extends Cubit<HealthTrackingState> {
  /// Creates the cubit.
  HealthTrackingCubit({required HealthTrackingRepository repository})
      : _repository = repository,
        super(const HealthTrackingState());

  final HealthTrackingRepository _repository;

  /// Loads the available HealthMetrics.
  Future<void> load() async {
    emit(state.copyWith(status: HealthTrackingStatus.loading));
    try {
      final items = await _repository.getHealthMetrics();
      emit(state.copyWith(status: HealthTrackingStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: HealthTrackingStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// RecordHealthMetric.
  Future<void> recordHealthMetric(HealthMetric healthMetric) async {
    // TODO(health_tracking): emit progress states and reload after mutation.
    await _repository.recordHealthMetric(healthMetric);
  }
}
