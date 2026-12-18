import 'package:glcore/glcore.dart';

import '../entities/food_diary_entry.dart';
import '../repositories/food_diary_repository.dart';

/// SaveFoodDiaryEntry use case for a single foodDiaryEntry.
class SaveFoodDiaryEntry extends UseCase<void, FoodDiaryEntry> {
  /// Creates the use case.
  SaveFoodDiaryEntry(this._repository);

  final FoodDiaryRepository _repository;

  @override
  Future<void> call(FoodDiaryEntry params) =>
      _repository.saveFoodDiaryEntry(params);
}
