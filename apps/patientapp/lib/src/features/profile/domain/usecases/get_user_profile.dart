import 'package:glcore/glcore.dart';

import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

/// Loads the signed-in user's profile.
class GetUserProfile extends UseCase<UserProfile, NoParams> {
  /// Creates the use case.
  GetUserProfile(this._repository);

  final ProfileRepository _repository;

  @override
  Future<UserProfile> call(NoParams params) => _repository.getUserProfile();
}
