import 'package:glconstants/glconstants.dart';

import '../entities/auth_user.dart';

/// Contract for authentication.
abstract class AuthRepository {
  /// Signs in with [email]/[password]; returns the user or `null`.
  Future<AuthUser?> signIn({required String email, required String password});

  /// Signs up with [email]/[password], optional [displayName], and optional [role].
  ///
  /// Returns the signed-up user when a session is created immediately, or
  /// `null` when the backend requires email confirmation first.
  Future<AuthUser?> signUp({
    required String email,
    required String password,
    String? displayName,
    UserRole? role,
  });

  /// Initiates Google OAuth sign-in.
  Future<AuthUser?> signInWithGoogle();

  /// Initiates Apple OAuth sign-in.
  Future<AuthUser?> signInWithApple();

  /// Sends a password reset email to [email].
  Future<void> resetPassword({required String email});

  /// Resends the sign-up confirmation email to [email].
  Future<void> resendConfirmationEmail({required String email});

  /// Signs the current user out.
  Future<void> signOut();

  /// Restores a persisted session, if any.
  Future<AuthUser?> restoreSession();

  /// Stream of auth state changes (`null` when signed out).
  Stream<AuthUser?> watchAuthState();
}
