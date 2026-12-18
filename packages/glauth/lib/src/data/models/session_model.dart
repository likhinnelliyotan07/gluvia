import 'package:glcore/glcore.dart';

import '../../domain/entities/auth_session.dart';
import 'auth_user_model.dart';

/// Data model for [AuthSession].
class SessionModel extends BaseModel<AuthSession> {
  /// Creates the model.
  const SessionModel({required this.user, required this.expiresAt});

  /// Deserializes from JSON.
  factory SessionModel.fromJson(Map<String, dynamic> json) => SessionModel(
        user: AuthUserModel.fromJson(
          json['user'] as Map<String, dynamic>,
        ),
        expiresAt: DateTime.parse(json['expires_at'] as String),
      );

  /// The signed-in user model.
  final AuthUserModel user;

  /// Session expiry.
  final DateTime expiresAt;

  @override
  AuthSession toEntity() => AuthSession(
        user: user.toEntity(),
        expiresAt: expiresAt,
      );

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'user': user.toJson(),
        'expires_at': expiresAt.toIso8601String(),
      };

  @override
  List<Object?> get props => [user, expiresAt];
}
