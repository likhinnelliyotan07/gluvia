import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/library_exercise.dart';
import '../../domain/repositories/exercise_library_repository.dart';
import '../datasources/exercise_library_remote_datasource.dart';

/// Implementation of [ExerciseLibraryRepository].
class ExerciseLibraryRepositoryImpl implements ExerciseLibraryRepository {
  /// Creates the repository.
  ExerciseLibraryRepositoryImpl(
      {required ExerciseLibraryRemoteDatasource remote})
      : _remote = remote;

  final ExerciseLibraryRemoteDatasource _remote;

  @override
  Future<List<LibraryExercise>> getLibraryExercises() async {
    try {
      final models = await _remote.fetchLibraryExercises();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveLibraryExercise(LibraryExercise libraryExercise) async {
    // TODO(data): persist through the remote backend.
  }
}
