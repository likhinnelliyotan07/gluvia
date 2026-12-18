import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/dashboard_metric.dart';
import '../../domain/repositories/dashboard_repository.dart';
import 'dashboard_state.dart';

/// View model for the dashboard feature.
class DashboardCubit extends Cubit<DashboardState> {
  /// Creates the cubit.
  DashboardCubit({required DashboardRepository repository})
      : _repository = repository,
        super(const DashboardState());

  final DashboardRepository _repository;

  /// Loads the available DashboardMetrics.
  Future<void> load() async {
    emit(state.copyWith(status: DashboardStatus.loading));
    try {
      final items = await _repository.getDashboardMetrics();
      emit(state.copyWith(status: DashboardStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: DashboardStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// RefreshDashboardMetrics.
  Future<void> refreshDashboardMetrics(DashboardMetric dashboardMetric) async {
    // TODO(dashboard): emit progress states and reload after mutation.
    await _repository.refreshDashboardMetrics(dashboardMetric);
  }
}
