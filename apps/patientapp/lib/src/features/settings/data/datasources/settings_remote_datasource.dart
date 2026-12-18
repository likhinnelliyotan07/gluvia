import '../models/user_preferences_model.dart';

/// Remote data source contract for the settings feature.
abstract class SettingsRemoteDatasource {
  /// Fetches the remote list of UserPreferences.
  Future<List<UserPreferencesModel>> fetchUserPreferences();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class SettingsRemoteDatasourceImpl implements SettingsRemoteDatasource {
  /// Creates the datasource.
  const SettingsRemoteDatasourceImpl();

  @override
  Future<List<UserPreferencesModel>> fetchUserPreferences() async {
    // TODO(data): fetch from the remote backend.
    return const <UserPreferencesModel>[];
  }
}
