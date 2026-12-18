import '../entities/library_exercise.dart';

/// Contract for the exercise_library repository.
abstract class ExerciseLibraryRepository {
  /// Loads the available LibraryExercises.
  Future<List<LibraryExercise>> getLibraryExercises();

  /// SaveLibraryExercise.
  Future<void> saveLibraryExercise(LibraryExercise libraryExercise);
}
