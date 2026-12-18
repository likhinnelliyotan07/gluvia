import 'package:equatable/equatable.dart';
import 'package:glconstants/glconstants.dart';

/// Shared user DTO used across features.
class UserModel extends Equatable {
  /// Creates a user model.
  const UserModel({
    required this.id,
    required this.email,
    required this.role,
    this.displayName,
  });

  /// Deserializes from JSON.
  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        email: json['email'] as String,
        role: UserRole.fromWireName(json['role'] as String? ?? 'patient'),
        displayName: json['display_name'] as String?,
      );

  /// Unique identifier.
  final String id;

  /// Contact email.
  final String email;

  /// Platform role.
  final UserRole role;

  /// Optional display name.
  final String? displayName;

  /// Serializes to JSON.
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'email': email,
        'role': role.wireName,
        'display_name': displayName,
      };

  @override
  List<Object?> get props => [id, email, role, displayName];
}
