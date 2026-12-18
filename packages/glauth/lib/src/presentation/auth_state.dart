import 'package:equatable/equatable.dart';

import '../domain/entities/auth_user.dart';

/// Lifecycle of the authentication flow.
enum AuthStatus { unknown, authenticated, unauthenticated }

/// Global authentication view state.
class AuthState extends Equatable {
  /// Creates the state.
  const AuthState({
    this.status = AuthStatus.unknown,
    this.user,
    this.errorMessage,
    this.isSignUpConfirmationPending = false,
  });

  /// Current authentication status.
  final AuthStatus status;

  /// The signed-in user, when authenticated.
  final AuthUser? user;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Whether a sign-up completed but still awaits email confirmation.
  final bool isSignUpConfirmationPending;

  @override
  List<Object?> get props =>
      [status, user, errorMessage, isSignUpConfirmationPending];
}
