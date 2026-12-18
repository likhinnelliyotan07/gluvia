import '../models/user_profile_model.dart';

/// Remote data source contract for the profile feature.
abstract class ProfileRemoteDatasource {
  /// Fetches the remote list of UserProfiles.
  Future<List<UserProfileModel>> fetchUserProfiles();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  /// Creates the datasource.
  const ProfileRemoteDatasourceImpl();

  @override
  Future<List<UserProfileModel>> fetchUserProfiles() async {
    // TODO(data): fetch from the remote backend.
    return const <UserProfileModel>[];
  }
}
