import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/nutrition_summary.dart';
import '../../domain/repositories/nutrition_repository.dart';
import 'nutrition_state.dart';

/// View model for the nutrition feature.
class NutritionCubit extends Cubit<NutritionState> {
  /// Creates the cubit.
  NutritionCubit({required NutritionRepository repository})
      : _repository = repository,
        super(const NutritionState());

  final NutritionRepository _repository;

  /// Loads the available NutritionSummaries.
  Future<void> load() async {
    emit(state.copyWith(status: NutritionStatus.loading));
    try {
      final items = await _repository.getNutritionSummaries();
      emit(state.copyWith(status: NutritionStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: NutritionStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveNutritionSummary.
  Future<void> saveNutritionSummary(NutritionSummary nutritionSummary) async {
    // TODO(nutrition): emit progress states and reload after mutation.
    await _repository.saveNutritionSummary(nutritionSummary);
  }
}
