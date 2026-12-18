import '../models/session_model.dart';

/// Contract for the remote auth data source.
abstract class AuthRemoteDatasource {
  /// Signs in remotely and returns a session model.
  Future<SessionModel> signIn({
    required String email,
    required String password,
  });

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
  Future<void> signOut() async {
    // TODO(auth): revoke the remote session.
  }
}
