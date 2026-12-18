import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/health_goal.dart';
import '../../domain/repositories/health_goals_repository.dart';
import 'health_goals_state.dart';

/// View model for the health_goals feature.
class HealthGoalsCubit extends Cubit<HealthGoalsState> {
  /// Creates the cubit.
  HealthGoalsCubit({required HealthGoalsRepository repository})
      : _repository = repository,
        super(const HealthGoalsState());

  final HealthGoalsRepository _repository;

  /// Loads the available HealthGoals.
  Future<void> load() async {
    emit(state.copyWith(status: HealthGoalsStatus.loading));
    try {
      final items = await _repository.getHealthGoals();
      emit(state.copyWith(status: HealthGoalsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: HealthGoalsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveHealthGoal.
  Future<void> saveHealthGoal(HealthGoal healthGoal) async {
    // TODO(health_goals): emit progress states and reload after mutation.
    await _repository.saveHealthGoal(healthGoal);
  }
}
