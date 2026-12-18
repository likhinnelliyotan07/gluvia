import 'package:glcore/glcore.dart';

import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

/// Loads the list of UserProfiles.
class GetUserProfiles extends UseCase<List<UserProfile>, NoParams> {
  /// Creates the use case.
  GetUserProfiles(this._repository);

  final ProfileRepository _repository;

  @override
  Future<List<UserProfile>> call(NoParams params) =>
      _repository.getUserProfiles();
}
