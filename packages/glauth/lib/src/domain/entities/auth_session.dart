import 'package:equatable/equatable.dart';

import 'auth_user.dart';

/// A persisted session for the signed-in [user].
class AuthSession extends Equatable {
  /// Creates a session.
  const AuthSession({required this.user, required this.expiresAt});

  /// The signed-in user.
  final AuthUser user;

  /// When the session expires.
  final DateTime expiresAt;

  /// Whether the session has expired.
  bool get isExpired => DateTime.now().isAfter(expiresAt);

  @override
  List<Object?> get props => [user, expiresAt];
}
