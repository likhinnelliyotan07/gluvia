import 'package:glcore/glcore.dart';

import '../entities/managed_user.dart';
import '../repositories/user_management_repository.dart';

/// UpdateManagedUser use case for a single managedUser.
class UpdateManagedUser extends UseCase<void, ManagedUser> {
  /// Creates the use case.
  UpdateManagedUser(this._repository);

  final UserManagementRepository _repository;

  @override
  Future<void> call(ManagedUser params) =>
      _repository.updateManagedUser(params);
}
