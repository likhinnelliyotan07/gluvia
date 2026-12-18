import 'package:glcore/glcore.dart';

import '../repositories/auth_repository.dart';

/// Signs the current user out.
class SignOut extends UseCase<void, NoParams> {
  /// Creates the use case.
  SignOut(this._repository);

  final AuthRepository _repository;

  @override
  Future<void> call(NoParams params) => _repository.signOut();
}
