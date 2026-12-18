import '../entities/auth_user.dart';

/// Contract for authentication.
abstract class AuthRepository {
  /// Signs in with [email]/[password]; returns the user or `null`.
  Future<AuthUser?> signIn({required String email, required String password});

  /// Signs the current user out.
  Future<void> signOut();

  /// Restores a persisted session, if any.
  Future<AuthUser?> restoreSession();

  /// Stream of auth state changes (`null` when signed out).
  Stream<AuthUser?> watchAuthState();
}
