import 'package:glcore/glcore.dart';

import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

/// Updates the signed-in user's profile.
class UpdateUserProfile extends UseCase<void, UserProfile> {
  /// Creates the use case.
  UpdateUserProfile(this._repository);

  final ProfileRepository _repository;

  @override
  Future<void> call(UserProfile params) =>
      _repository.updateUserProfile(params);
}
