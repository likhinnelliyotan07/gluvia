import 'package:glcore/glcore.dart';

import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

/// Observes auth state changes.
class WatchAuthState extends UseCase<Stream<AuthUser?>, NoParams> {
  /// Creates the use case.
  WatchAuthState(this._repository);

  final AuthRepository _repository;

  @override
  Future<Stream<AuthUser?>> call(NoParams params) async =>
      _repository.watchAuthState();
}
