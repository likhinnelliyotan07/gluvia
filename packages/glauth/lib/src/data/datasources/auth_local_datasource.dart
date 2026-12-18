import '../models/session_model.dart';

/// Contract for the local (cached) auth session.
abstract class AuthLocalDatasource {
  /// Persists a session.
  Future<void> saveSession(SessionModel session);

  /// Restores the cached session, if any.
  Future<SessionModel?> restoreSession();

  /// Clears the cached session.
  Future<void> clearSession();
}

/// In-memory session cache placeholder.
///
/// TODO(auth): back this with the glstorage secure storage service.
class AuthLocalDatasourceImpl implements AuthLocalDatasource {
  SessionModel? _session;

  @override
  Future<void> saveSession(SessionModel session) async => _session = session;

  @override
  Future<SessionModel?> restoreSession() async => _session;

  @override
  Future<void> clearSession() async => _session = null;
}
