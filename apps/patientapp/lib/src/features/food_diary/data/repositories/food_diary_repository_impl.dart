import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/food_diary_entry.dart';
import '../../domain/repositories/food_diary_repository.dart';
import '../datasources/food_diary_remote_datasource.dart';

/// Implementation of [FoodDiaryRepository].
class FoodDiaryRepositoryImpl implements FoodDiaryRepository {
  /// Creates the repository.
  FoodDiaryRepositoryImpl({required FoodDiaryRemoteDatasource remote})
      : _remote = remote;

  final FoodDiaryRemoteDatasource _remote;

  @override
  Future<List<FoodDiaryEntry>> getFoodDiaryEntries() async {
    try {
      final models = await _remote.fetchFoodDiaryEntries();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveFoodDiaryEntry(FoodDiaryEntry foodDiaryEntry) async {
    // TODO(data): persist through the remote backend.
  }
}
