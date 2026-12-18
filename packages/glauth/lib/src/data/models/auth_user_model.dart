import 'package:glconstants/glconstants.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/auth_user.dart';

/// Data model for [AuthUser].
class AuthUserModel extends BaseModel<AuthUser> {
  /// Creates the model.
  const AuthUserModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.email,
    required this.role,
    this.displayName,
  });

  /// Deserializes from JSON.
  factory AuthUserModel.fromJson(Map<String, dynamic> json) => AuthUserModel(
        id: json['id'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
        email: json['email'] as String,
        role: UserRole.fromWireName(json['role'] as String? ?? 'patient'),
        displayName: json['display_name'] as String?,
      );

  /// Unique identifier.
  final String id;

  /// Creation timestamp.
  final DateTime createdAt;

  /// Last update timestamp.
  final DateTime updatedAt;

  /// Contact email.
  final String email;

  /// Platform role.
  final UserRole role;

  /// Optional display name.
  final String? displayName;

  @override
  AuthUser toEntity() => AuthUser(
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        email: email,
        role: role,
        displayName: displayName,
      );

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
        'email': email,
        'role': role.wireName,
        'display_name': displayName,
      };

  @override
  List<Object?> get props =>
      [id, createdAt, updatedAt, email, role, displayName];
}
