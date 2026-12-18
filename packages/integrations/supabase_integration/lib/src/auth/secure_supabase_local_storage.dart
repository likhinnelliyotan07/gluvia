import 'package:glstorage/glstorage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Persists the Supabase auth session in platform secure storage
/// (Keychain/Keystore) instead of the SharedPreferences default.
class SecureSupabaseLocalStorage extends LocalStorage {
  /// Creates the adapter over [secureStorage].
  SecureSupabaseLocalStorage({required SecureStorageService secureStorage})
      : _secureStorage = secureStorage;

  static const String _sessionKey = 'gluvia.supabase.session';

  final SecureStorageService _secureStorage;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasAccessToken() async => await accessToken() != null;

  @override
  Future<String?> accessToken() => _secureStorage.read(_sessionKey);

  @override
  Future<void> removePersistedSession() => _secureStorage.delete(_sessionKey);

  @override
  Future<void> persistSession(String persistSessionString) =>
      _secureStorage.write(_sessionKey, persistSessionString);
}
