import '../entities/managed_user.dart';

/// Contract for the user_management repository.
abstract class UserManagementRepository {
  /// Loads the available ManagedUsers.
  Future<List<ManagedUser>> getManagedUsers();

  /// UpdateManagedUser.
  Future<void> updateManagedUser(ManagedUser managedUser);
}
