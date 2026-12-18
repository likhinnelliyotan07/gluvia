import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/health_plan.dart';
import '../../domain/repositories/health_plans_repository.dart';
import 'health_plans_state.dart';

/// View model for the health_plans feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class HealthPlansCubit extends Cubit<HealthPlansState> {
  /// Creates the cubit.
  HealthPlansCubit({required HealthPlansRepository repository})
      : _repository = repository,
        super(const HealthPlansState());

  final HealthPlansRepository _repository;

  /// Loads the available HealthPlans.
  Future<void> load() async {
    emit(state.copyWith(status: HealthPlansStatus.loading));
    try {
      final items = await _repository.getHealthPlans();
      emit(state.copyWith(status: HealthPlansStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: HealthPlansStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// CreateHealthPlan.
  Future<void> createHealthPlan(HealthPlan healthPlan) async {
    // TODO(health_plans): emit progress states and reload after mutation.
    await _repository.createHealthPlan(healthPlan);
  }
}
