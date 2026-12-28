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
    this.isLoading = false,
    this.isSignUpConfirmationPending = false,
    this.isConfirmationResent = false,
    this.pendingEmail,
    this.isPasswordResetSent = false,
  });

  /// Current authentication status.
  final AuthStatus status;

  /// The signed-in user, when authenticated.
  final AuthUser? user;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Whether an auth request is currently in flight.
  final bool isLoading;

  /// Whether a sign-up completed but still awaits email confirmation.
  final bool isSignUpConfirmationPending;

  /// Whether a confirmation email was re-sent.
  final bool isConfirmationResent;

  /// Email awaiting confirmation, if any.
  final String? pendingEmail;

  /// Whether a password reset email was dispatched.
  final bool isPasswordResetSent;

  @override
  List<Object?> get props => [
        status,
        user,
        errorMessage,
        isLoading,
        isSignUpConfirmationPending,
        isConfirmationResent,
        pendingEmail,
        isPasswordResetSent,
      ];
}
