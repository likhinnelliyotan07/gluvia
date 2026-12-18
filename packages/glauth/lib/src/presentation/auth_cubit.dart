import 'package:flutter_bloc/flutter_bloc.dart';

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
    emit(const AuthState(status: AuthStatus.unknown));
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
  }) async {
    emit(const AuthState(status: AuthStatus.unknown));
    try {
      final user = await _repository.signUp(
        email: email,
        password: password,
        displayName: displayName,
      );
      if (user == null) {
        emit(
          const AuthState(
            status: AuthStatus.unauthenticated,
            isSignUpConfirmationPending: true,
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
