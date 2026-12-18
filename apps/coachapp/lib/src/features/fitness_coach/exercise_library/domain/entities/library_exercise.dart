import 'package:glcore/glcore.dart';

/// Placeholder entity for the fitness_coach/exercise_library feature.
///
/// TODO(exercise_library): replace the sample fields with production domain
/// models once the backend schema is defined.
class LibraryExercise extends BaseEntity {
  /// Creates a libraryExercise.
  const LibraryExercise({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required this.title,
    this.description,
  });

  /// Sample display field.
  final String title;

  /// Sample detail field.
  final String? description;

  @override
  List<Object?> get props => [...super.props, title, description];
}
