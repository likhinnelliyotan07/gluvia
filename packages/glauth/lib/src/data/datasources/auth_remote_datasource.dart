import '../models/session_model.dart';

/// Contract for the remote auth data source.
abstract class AuthRemoteDatasource {
  /// Signs in remotely and returns a session model.
  Future<SessionModel> signIn({
    required String email,
    required String password,
  });

  /// Signs up remotely; returns the session model when one is created
  /// immediately, or `null` when email confirmation is required first.
  Future<SessionModel?> signUp({
    required String email,
    required String password,
    String? displayName,
  });

  /// Restores the remote session, if the backend has a persisted one.
  Future<SessionModel?> restoreSession();

  /// Signs out remotely.
  Future<void> signOut();
}

/// Placeholder until the Supabase integration is wired.
///
/// TODO(auth): implement against Supabase auth. Deliberately not faked so
/// the sign-in flow can never be mistaken for production behavior.
class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  /// Creates the placeholder datasource.
  const AuthRemoteDatasourceImpl();

  @override
  Future<SessionModel> signIn({
    required String email,
    required String password,
  }) async {
    throw UnimplementedError(
      'AuthRemoteDatasourceImpl.signIn is not implemented yet',
    );
  }

  @override
  Future<SessionModel?> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    throw UnimplementedError(
      'AuthRemoteDatasourceImpl.signUp is not implemented yet',
    );
  }

  @override
  Future<SessionModel?> restoreSession() async => null;

  @override
  Future<void> signOut() async {
    // TODO(auth): revoke the remote session.
  }
}
