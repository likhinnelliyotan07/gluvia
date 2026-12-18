import 'package:glcore/glcore.dart';

import '../entities/user_preferences.dart';
import '../repositories/settings_repository.dart';

/// Loads the list of UserPreferences.
class GetUserPreferences extends UseCase<List<UserPreferences>, NoParams> {
  /// Creates the use case.
  GetUserPreferences(this._repository);

  final SettingsRepository _repository;

  @override
  Future<List<UserPreferences>> call(NoParams params) =>
      _repository.getUserPreferences();
}
