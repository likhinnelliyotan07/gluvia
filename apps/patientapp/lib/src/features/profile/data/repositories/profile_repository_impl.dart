import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';
import '../models/user_profile_model.dart';

/// Implementation of [ProfileRepository].
class ProfileRepositoryImpl implements ProfileRepository {
  /// Creates the repository.
  ProfileRepositoryImpl({required ProfileRemoteDatasource remote})
      : _remote = remote;

  final ProfileRemoteDatasource _remote;

  @override
  Future<UserProfile> getUserProfile() async {
    try {
      return (await _remote.fetchProfile()).toEntity();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> updateUserProfile(UserProfile profile) async {
    final model = UserProfileModel.fromEntity(profile);
    try {
      await _remote.persistProfile({
        ...model.toUserJson(),
        ...model.toPatientJson(),
      });
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }
}
