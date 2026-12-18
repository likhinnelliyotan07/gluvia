import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';

/// Implementation of [ProfileRepository].
class ProfileRepositoryImpl implements ProfileRepository {
  /// Creates the repository.
  ProfileRepositoryImpl({required ProfileRemoteDatasource remote})
      : _remote = remote;

  final ProfileRemoteDatasource _remote;

  @override
  Future<List<UserProfile>> getUserProfiles() async {
    try {
      final models = await _remote.fetchUserProfiles();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> updateUserProfile(UserProfile userProfile) async {
    // TODO(data): persist through the remote backend.
  }
}
