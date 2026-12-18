import 'package:glcore/glcore.dart';

import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

/// Restores a persisted session.
class RestoreSession extends UseCase<AuthUser?, NoParams> {
  /// Creates the use case.
  RestoreSession(this._repository);

  final AuthRepository _repository;

  @override
  Future<AuthUser?> call(NoParams params) => _repository.restoreSession();
}
