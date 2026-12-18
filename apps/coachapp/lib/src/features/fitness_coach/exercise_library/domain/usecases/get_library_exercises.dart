import 'package:glcore/glcore.dart';

import '../entities/library_exercise.dart';
import '../repositories/exercise_library_repository.dart';

/// Loads the list of LibraryExercises.
class GetLibraryExercises extends UseCase<List<LibraryExercise>, NoParams> {
  /// Creates the use case.
  GetLibraryExercises(this._repository);

  final ExerciseLibraryRepository _repository;

  @override
  Future<List<LibraryExercise>> call(NoParams params) =>
      _repository.getLibraryExercises();
}
