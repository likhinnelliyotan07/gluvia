import '../entities/user_profile.dart';

/// Contract for the profile repository.
abstract class ProfileRepository {
  /// Loads the signed-in user's profile.
  Future<UserProfile> getUserProfile();

  /// Updates the signed-in user's [profile].
  Future<void> updateUserProfile(UserProfile profile);
}
