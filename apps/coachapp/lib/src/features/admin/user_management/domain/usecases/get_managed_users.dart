import 'package:glcore/glcore.dart';

import '../entities/managed_user.dart';
import '../repositories/user_management_repository.dart';

/// Loads the list of ManagedUsers.
class GetManagedUsers extends UseCase<List<ManagedUser>, NoParams> {
  /// Creates the use case.
  GetManagedUsers(this._repository);

  final UserManagementRepository _repository;

  @override
  Future<List<ManagedUser>> call(NoParams params) =>
      _repository.getManagedUsers();
}
