import 'package:equatable/equatable.dart';

import '../../domain/entities/library_exercise.dart';

/// View status for the exercise_library feature.
enum ExerciseLibraryStatus { initial, loading, success, failure }

/// View state for the exercise_library feature.
class ExerciseLibraryState extends Equatable {
  /// Creates the state.
  const ExerciseLibraryState({
    this.status = ExerciseLibraryStatus.initial,
    this.items = const <LibraryExercise>[],
    this.errorMessage,
  });

  /// Current status.
  final ExerciseLibraryStatus status;

  /// Loaded LibraryExercises.
  final List<LibraryExercise> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  ExerciseLibraryState copyWith({
    ExerciseLibraryStatus? status,
    List<LibraryExercise>? items,
    String? errorMessage,
  }) =>
      ExerciseLibraryState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
