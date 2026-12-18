import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/nutrition_summary.dart';
import '../../domain/repositories/nutrition_repository.dart';
import '../datasources/nutrition_remote_datasource.dart';

/// Implementation of [NutritionRepository].
class NutritionRepositoryImpl implements NutritionRepository {
  /// Creates the repository.
  NutritionRepositoryImpl({required NutritionRemoteDatasource remote})
      : _remote = remote;

  final NutritionRemoteDatasource _remote;

  @override
  Future<List<NutritionSummary>> getNutritionSummaries() async {
    try {
      final models = await _remote.fetchNutritionSummaries();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveNutritionSummary(NutritionSummary nutritionSummary) async {
    // TODO(data): persist through the remote backend.
  }
}
