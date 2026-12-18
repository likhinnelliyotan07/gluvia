import '../models/library_exercise_model.dart';

/// Remote data source contract for the exercise_library feature.
abstract class ExerciseLibraryRemoteDatasource {
  /// Fetches the remote list of LibraryExercises.
  Future<List<LibraryExerciseModel>> fetchLibraryExercises();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class ExerciseLibraryRemoteDatasourceImpl
    implements ExerciseLibraryRemoteDatasource {
  /// Creates the datasource.
  const ExerciseLibraryRemoteDatasourceImpl();

  @override
  Future<List<LibraryExerciseModel>> fetchLibraryExercises() async {
    // TODO(data): fetch from the remote backend.
    return const <LibraryExerciseModel>[];
  }
}
