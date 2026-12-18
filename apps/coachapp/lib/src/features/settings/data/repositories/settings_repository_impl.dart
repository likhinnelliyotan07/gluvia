import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/user_preferences.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_remote_datasource.dart';

/// Implementation of [SettingsRepository].
class SettingsRepositoryImpl implements SettingsRepository {
  /// Creates the repository.
  SettingsRepositoryImpl({required SettingsRemoteDatasource remote})
      : _remote = remote;

  final SettingsRemoteDatasource _remote;

  @override
  Future<List<UserPreferences>> getUserPreferences() async {
    try {
      final models = await _remote.fetchUserPreferences();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> updateUserPreferences(UserPreferences userPreferences) async {
    // TODO(data): persist through the remote backend.
  }
}
