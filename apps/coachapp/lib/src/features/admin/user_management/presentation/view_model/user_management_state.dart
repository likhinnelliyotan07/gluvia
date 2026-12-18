import 'package:equatable/equatable.dart';

import '../../domain/entities/managed_user.dart';

/// View status for the user_management feature.
enum UserManagementStatus { initial, loading, success, failure }

/// View state for the user_management feature.
class UserManagementState extends Equatable {
  /// Creates the state.
  const UserManagementState({
    this.status = UserManagementStatus.initial,
    this.items = const <ManagedUser>[],
    this.errorMessage,
  });

  /// Current status.
  final UserManagementStatus status;

  /// Loaded ManagedUsers.
  final List<ManagedUser> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  UserManagementState copyWith({
    UserManagementStatus? status,
    List<ManagedUser>? items,
    String? errorMessage,
  }) =>
      UserManagementState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
