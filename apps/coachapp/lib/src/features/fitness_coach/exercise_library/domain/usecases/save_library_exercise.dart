import 'package:glcore/glcore.dart';

import '../entities/library_exercise.dart';
import '../repositories/exercise_library_repository.dart';

/// SaveLibraryExercise use case for a single libraryExercise.
class SaveLibraryExercise extends UseCase<void, LibraryExercise> {
  /// Creates the use case.
  SaveLibraryExercise(this._repository);

  final ExerciseLibraryRepository _repository;

  @override
  Future<void> call(LibraryExercise params) =>
      _repository.saveLibraryExercise(params);
}
