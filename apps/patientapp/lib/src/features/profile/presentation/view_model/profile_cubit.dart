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

  /// Loads the signed-in user's profile.
  Future<void> load() async {
    emit(
      state.copyWith(
        status: ProfileStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );
    try {
      final profile = await _repository.getUserProfile();
      emit(state.copyWith(status: ProfileStatus.success, profile: profile));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: error.message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  /// Saves the edited [profile] and reloads it.
  Future<void> save(UserProfile profile) async {
    emit(
      state.copyWith(
        status: ProfileStatus.saving,
        errorMessage: null,
        successMessage: null,
      ),
    );
    try {
      await _repository.updateUserProfile(profile);
      emit(
        state.copyWith(
          status: ProfileStatus.success,
          profile: profile,
          successMessage: 'profileSaved',
        ),
      );
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.success,
          errorMessage: error.message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.success,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
