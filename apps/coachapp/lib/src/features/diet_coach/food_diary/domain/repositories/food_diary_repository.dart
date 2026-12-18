import '../entities/food_diary_entry.dart';

/// Contract for the food_diary repository.
abstract class FoodDiaryRepository {
  /// Loads the available FoodDiaryEntries.
  Future<List<FoodDiaryEntry>> getFoodDiaryEntries();

  /// SaveFoodDiaryEntry.
  Future<void> saveFoodDiaryEntry(FoodDiaryEntry foodDiaryEntry);
}
