import 'package:equatable/equatable.dart';

import '../../domain/entities/user_preferences.dart';

/// View status for the settings feature.
enum SettingsStatus { initial, loading, success, failure }

/// View state for the settings feature.
class SettingsState extends Equatable {
  /// Creates the state.
  const SettingsState({
    this.status = SettingsStatus.initial,
    this.items = const <UserPreferences>[],
    this.errorMessage,
  });

  /// Current status.
  final SettingsStatus status;

  /// Loaded UserPreferences.
  final List<UserPreferences> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  SettingsState copyWith({
    SettingsStatus? status,
    List<UserPreferences>? items,
    String? errorMessage,
  }) =>
      SettingsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
