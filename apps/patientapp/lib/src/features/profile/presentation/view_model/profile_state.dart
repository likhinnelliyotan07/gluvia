import 'package:equatable/equatable.dart';

import '../../domain/entities/user_profile.dart';

/// View status for the profile feature.
enum ProfileStatus { initial, loading, saving, success, failure }

/// View state for the profile feature.
class ProfileState extends Equatable {
  /// Creates the state.
  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.errorMessage,
    this.successMessage,
  });

  /// Current status.
  final ProfileStatus status;

  /// Loaded profile.
  final UserProfile? profile;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Confirmation for the last successful save.
  final String? successMessage;

  /// Returns a copy with the provided fields replaced.
  ProfileState copyWith({
    ProfileStatus? status,
    UserProfile? profile,
    String? errorMessage,
    String? successMessage,
  }) =>
      ProfileState(
        status: status ?? this.status,
        profile: profile ?? this.profile,
        errorMessage: errorMessage,
        successMessage: successMessage,
      );

  @override
  List<Object?> get props => [status, profile, errorMessage, successMessage];
}
