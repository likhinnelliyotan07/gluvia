import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import 'profile_state.dart';

/// View model for the profile feature.
class ProfileCubit extends Cubit<ProfileState> {
  /// Creates the cubit.
  ProfileCubit({required ProfileRepository repository})
      : _repository = repository,
        super(const ProfileState());

  final ProfileRepository _repository;

  /// Loads the available UserProfiles.
  Future<void> load() async {
    emit(state.copyWith(status: ProfileStatus.loading));
    try {
      final items = await _repository.getUserProfiles();
      emit(state.copyWith(status: ProfileStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// UpdateUserProfile.
  Future<void> updateUserProfile(UserProfile userProfile) async {
    // TODO(profile): emit progress states and reload after mutation.
    await _repository.updateUserProfile(userProfile);
  }
}
