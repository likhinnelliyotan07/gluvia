import 'package:equatable/equatable.dart';

import '../../domain/entities/care_team_member.dart';

/// View status for the care_team feature.
enum CareTeamStatus { initial, loading, success, failure }

/// View state for the care_team feature.
class CareTeamState extends Equatable {
  /// Creates the state.
  const CareTeamState({
    this.status = CareTeamStatus.initial,
    this.items = const <CareTeamMember>[],
    this.errorMessage,
  });

  /// Current status.
  final CareTeamStatus status;

  /// Loaded CareTeamMembers.
  final List<CareTeamMember> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  CareTeamState copyWith({
    CareTeamStatus? status,
    List<CareTeamMember>? items,
    String? errorMessage,
  }) =>
      CareTeamState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
