import 'package:glcore/glcore.dart';

import '../entities/food_diary_entry.dart';
import '../repositories/food_diary_repository.dart';

/// Loads the list of FoodDiaryEntries.
class GetFoodDiaryEntries extends UseCase<List<FoodDiaryEntry>, NoParams> {
  /// Creates the use case.
  GetFoodDiaryEntries(this._repository);

  final FoodDiaryRepository _repository;

  @override
  Future<List<FoodDiaryEntry>> call(NoParams params) =>
      _repository.getFoodDiaryEntries();
}
