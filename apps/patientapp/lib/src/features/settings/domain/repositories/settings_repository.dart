import '../entities/user_preferences.dart';

/// Contract for the settings repository.
abstract class SettingsRepository {
  /// Loads the available UserPreferences.
  Future<List<UserPreferences>> getUserPreferences();

  /// UpdateUserPreferences.
  Future<void> updateUserPreferences(UserPreferences userPreferences);
}
