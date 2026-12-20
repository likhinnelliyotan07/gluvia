import 'package:glconstants/glconstants.dart';
import 'package:glcore/glcore.dart';

import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

/// Parameters for [SignUp].
class SignUpParams {
  /// Creates sign-up parameters.
  const SignUpParams({
    required this.email,
    required this.password,
    this.displayName,
    this.role,
  });

  /// Account email.
  final String email;

  /// Account password.
  final String password;

  /// Optional display name.
  final String? displayName;

  /// Optional user role.
  final UserRole? role;
}

/// Signs a user up.
class SignUp extends UseCase<AuthUser?, SignUpParams> {
  /// Creates the use case.
  SignUp(this._repository);

  final AuthRepository _repository;

  @override
  Future<AuthUser?> call(SignUpParams params) => _repository.signUp(
        email: params.email,
        password: params.password,
        displayName: params.displayName,
        role: params.role,
      );
}
