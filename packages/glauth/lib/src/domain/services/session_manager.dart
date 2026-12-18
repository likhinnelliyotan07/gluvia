import '../entities/auth_session.dart';

/// Contract for persisting sessions across restarts.
abstract class SessionManager {
  /// Persists [session].
  Future<void> save(AuthSession session);

  /// Restores the persisted session, if any.
  Future<AuthSession?> restore();

  /// Clears the persisted session.
  Future<void> clear();
}
