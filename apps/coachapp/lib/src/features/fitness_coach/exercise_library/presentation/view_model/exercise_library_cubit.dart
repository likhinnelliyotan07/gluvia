import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/library_exercise.dart';
import '../../domain/repositories/exercise_library_repository.dart';
import 'exercise_library_state.dart';

/// View model for the exercise_library feature.
class ExerciseLibraryCubit extends Cubit<ExerciseLibraryState> {
  /// Creates the cubit.
  ExerciseLibraryCubit({required ExerciseLibraryRepository repository})
      : _repository = repository,
        super(const ExerciseLibraryState());

  final ExerciseLibraryRepository _repository;

  /// Loads the available LibraryExercises.
  Future<void> load() async {
    emit(state.copyWith(status: ExerciseLibraryStatus.loading));
    try {
      final items = await _repository.getLibraryExercises();
      emit(state.copyWith(status: ExerciseLibraryStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: ExerciseLibraryStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveLibraryExercise.
  Future<void> saveLibraryExercise(LibraryExercise libraryExercise) async {
    // TODO(exercise_library): emit progress states and reload after mutation.
    await _repository.saveLibraryExercise(libraryExercise);
  }
}
