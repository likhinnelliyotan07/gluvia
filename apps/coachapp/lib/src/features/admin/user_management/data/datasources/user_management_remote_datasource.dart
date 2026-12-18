import '../models/managed_user_model.dart';

/// Remote data source contract for the user_management feature.
abstract class UserManagementRemoteDatasource {
  /// Fetches the remote list of ManagedUsers.
  Future<List<ManagedUserModel>> fetchManagedUsers();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class UserManagementRemoteDatasourceImpl
    implements UserManagementRemoteDatasource {
  /// Creates the datasource.
  const UserManagementRemoteDatasourceImpl();

  @override
  Future<List<ManagedUserModel>> fetchManagedUsers() async {
    // TODO(data): fetch from the remote backend.
    return const <ManagedUserModel>[];
  }
}
