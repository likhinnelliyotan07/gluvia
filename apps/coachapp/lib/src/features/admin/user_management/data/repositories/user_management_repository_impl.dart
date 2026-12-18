import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/managed_user.dart';
import '../../domain/repositories/user_management_repository.dart';
import '../datasources/user_management_remote_datasource.dart';

/// Implementation of [UserManagementRepository].
class UserManagementRepositoryImpl implements UserManagementRepository {
  /// Creates the repository.
  UserManagementRepositoryImpl({required UserManagementRemoteDatasource remote})
      : _remote = remote;

  final UserManagementRemoteDatasource _remote;

  @override
  Future<List<ManagedUser>> getManagedUsers() async {
    try {
      final models = await _remote.fetchManagedUsers();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> updateManagedUser(ManagedUser managedUser) async {
    // TODO(data): persist through the remote backend.
  }
}
