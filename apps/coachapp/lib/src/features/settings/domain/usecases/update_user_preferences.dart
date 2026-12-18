import 'package:glcore/glcore.dart';

import '../entities/user_preferences.dart';
import '../repositories/settings_repository.dart';

/// UpdateUserPreferences use case for a single userPreferences.
class UpdateUserPreferences extends UseCase<void, UserPreferences> {
  /// Creates the use case.
  UpdateUserPreferences(this._repository);

  final SettingsRepository _repository;

  @override
  Future<void> call(UserPreferences params) =>
      _repository.updateUserPreferences(params);
}
