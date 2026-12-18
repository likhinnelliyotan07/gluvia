import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/food_diary_entry.dart';
import '../../domain/repositories/food_diary_repository.dart';
import 'food_diary_state.dart';

/// View model for the food_diary feature.
class FoodDiaryCubit extends Cubit<FoodDiaryState> {
  /// Creates the cubit.
  FoodDiaryCubit({required FoodDiaryRepository repository})
      : _repository = repository,
        super(const FoodDiaryState());

  final FoodDiaryRepository _repository;

  /// Loads the available FoodDiaryEntries.
  Future<void> load() async {
    emit(state.copyWith(status: FoodDiaryStatus.loading));
    try {
      final items = await _repository.getFoodDiaryEntries();
      emit(state.copyWith(status: FoodDiaryStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: FoodDiaryStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveFoodDiaryEntry.
  Future<void> saveFoodDiaryEntry(FoodDiaryEntry foodDiaryEntry) async {
    // TODO(food_diary): emit progress states and reload after mutation.
    await _repository.saveFoodDiaryEntry(foodDiaryEntry);
  }
}
