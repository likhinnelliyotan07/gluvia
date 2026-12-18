import '../entities/user_profile.dart';

/// Contract for the profile repository.
abstract class ProfileRepository {
  /// Loads the available UserProfiles.
  Future<List<UserProfile>> getUserProfiles();

  /// UpdateUserProfile.
  Future<void> updateUserProfile(UserProfile userProfile);
}
