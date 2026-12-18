import 'package:equatable/equatable.dart';

import '../../domain/entities/user_profile.dart';

/// View status for the profile feature.
enum ProfileStatus { initial, loading, success, failure }

/// View state for the profile feature.
class ProfileState extends Equatable {
  /// Creates the state.
  const ProfileState({
    this.status = ProfileStatus.initial,
    this.items = const <UserProfile>[],
    this.errorMessage,
  });

  /// Current status.
  final ProfileStatus status;

  /// Loaded UserProfiles.
  final List<UserProfile> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  ProfileState copyWith({
    ProfileStatus? status,
    List<UserProfile>? items,
    String? errorMessage,
  }) =>
      ProfileState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
