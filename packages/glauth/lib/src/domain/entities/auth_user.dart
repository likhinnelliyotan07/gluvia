import 'package:glconstants/glconstants.dart';
import 'package:glcore/glcore.dart';

/// The authenticated user identity.
class AuthUser extends BaseEntity {
  /// Creates an authenticated user.
  const AuthUser({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required this.email,
    required this.role,
    this.displayName,
  });

  /// Contact email.
  final String email;

  /// Platform role.
  final UserRole role;

  /// Optional display name.
  final String? displayName;

  @override
  List<Object?> get props => [...super.props, email, role, displayName];
}
