import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/meal_plan.dart';
import '../../domain/repositories/meal_plans_repository.dart';
import 'meal_plans_state.dart';

/// View model for the meal_plans feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class MealPlansCubit extends Cubit<MealPlansState> {
  /// Creates the cubit.
  MealPlansCubit({required MealPlansRepository repository})
      : _repository = repository,
        super(const MealPlansState());

  final MealPlansRepository _repository;

  /// Loads the available MealPlans.
  Future<void> load() async {
    emit(state.copyWith(status: MealPlansStatus.loading));
    try {
      final items = await _repository.getMealPlans();
      emit(state.copyWith(status: MealPlansStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: MealPlansStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// CreateMealPlan.
  Future<void> createMealPlan(MealPlan mealPlan) async {
    // TODO(meal_plans): emit progress states and reload after mutation.
    await _repository.createMealPlan(mealPlan);
  }
}
