import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glconstants/glconstants.dart';

import '../domain/entities/auth_user.dart';
import '../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

/// Global authentication view model.
///
/// Kept intentionally small: sign in, sign up, sign out and session
/// restore. All rules live in the repository/use cases.
class AuthCubit extends Cubit<AuthState> {
  /// Creates the cubit.
  AuthCubit({required AuthRepository repository})
      : _repository = repository,
        super(const AuthState());

  final AuthRepository _repository;

  /// Attempts to sign in with [email]/[password].
  Future<void> signIn({required String email, required String password}) async {
    emit(const AuthState(status: AuthStatus.unauthenticated, isLoading: true));
    try {
      final user = await _repository.signIn(email: email, password: password);
      if (user == null) {
        emit(const AuthState(status: AuthStatus.unauthenticated));
      } else {
        emit(AuthState(status: AuthStatus.authenticated, user: user));
      }
    } on GlAuthException catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.message,
          pendingEmail: error.message.toLowerCase().contains('not confirmed')
              ? email.trim()
              : null,
        ),
      );
    } catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Attempts to sign up with [email]/[password] and an optional
  /// [displayName].
  ///
  /// Emits [AuthState.isSignUpConfirmationPending] when the backend
  /// requires email confirmation before a session exists.
  Future<void> signUp({
    required String email,
    required String password,
    String? displayName,
    UserRole? role,
  }) async {
    emit(const AuthState(status: AuthStatus.unauthenticated, isLoading: true));
    try {
      final user = await _repository.signUp(
        email: email,
        password: password,
        displayName: displayName,
        role: role,
      );
      if (user == null) {
        emit(
          AuthState(
            status: AuthStatus.unauthenticated,
            isSignUpConfirmationPending: true,
            pendingEmail: email.trim(),
          ),
        );
      } else {
        emit(AuthState(status: AuthStatus.authenticated, user: user));
      }
    } on GlAuthException catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.message,
          pendingEmail: error.message.toLowerCase().contains('not confirmed')
              ? email.trim()
              : null,
        ),
      );
    } catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Signs in using Google OAuth.
  Future<void> signInWithGoogle() =>
      _runSocialAuth(_repository.signInWithGoogle);

  /// Signs in using Apple OAuth.
  Future<void> signInWithApple() => _runSocialAuth(_repository.signInWithApple);

  /// Sends a password reset email to [email].
  Future<void> resetPassword({required String email}) async {
    emit(const AuthState(status: AuthStatus.unauthenticated, isLoading: true));
    try {
      await _repository.resetPassword(email: email);
      emit(
        const AuthState(
          status: AuthStatus.unauthenticated,
          isPasswordResetSent: true,
        ),
      );
    } on GlAuthException catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.message,
          pendingEmail: error.message.toLowerCase().contains('not confirmed')
              ? email.trim()
              : null,
        ),
      );
    } catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Resends the sign-up confirmation email to [email].
  Future<void> resendConfirmationEmail({required String email}) async {
    emit(
      AuthState(
        status: AuthStatus.unauthenticated,
        isLoading: true,
        pendingEmail: email.trim(),
      ),
    );
    try {
      await _repository.resendConfirmationEmail(email: email);
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          isConfirmationResent: true,
          pendingEmail: email.trim(),
        ),
      );
    } on GlAuthException catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.message,
          pendingEmail: email.trim(),
        ),
      );
    } catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.toString(),
          pendingEmail: email.trim(),
        ),
      );
    }
  }

  Future<void> _runSocialAuth(Future<AuthUser?> Function() action) async {
    emit(const AuthState(status: AuthStatus.unauthenticated, isLoading: true));
    try {
      final user = await action();
      if (user == null) {
        emit(const AuthState(status: AuthStatus.unauthenticated));
      } else {
        emit(AuthState(status: AuthStatus.authenticated, user: user));
      }
    } on GlAuthException catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.message,
        ),
      );
    } catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Signs the current user out.
  Future<void> signOut() async {
    await _repository.signOut();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }

  /// Restores a persisted session (if any).
  Future<void> restoreSession() async {
    final user = await _repository.restoreSession();
    if (user == null) {
      emit(const AuthState(status: AuthStatus.unauthenticated));
    } else {
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    }
  }
}

/// Auth-specific exception surfaced to the view layer.
class GlAuthException implements Exception {
  /// Creates the exception.
  const GlAuthException(this.message);

  /// Human-readable description (internal, not for direct UI display).
  final String message;
}
