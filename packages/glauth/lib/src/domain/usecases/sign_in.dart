import 'package:glcore/glcore.dart';

import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

/// Parameters for [SignIn].
class SignInParams {
  /// Creates sign-in parameters.
  const SignInParams({required this.email, required this.password});

  /// Account email.
  final String email;

  /// Account password.
  final String password;
}

/// Signs a user in.
class SignIn extends UseCase<AuthUser?, SignInParams> {
  /// Creates the use case.
  SignIn(this._repository);

  final AuthRepository _repository;

  @override
  Future<AuthUser?> call(SignInParams params) =>
      _repository.signIn(email: params.email, password: params.password);
}
