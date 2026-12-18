import 'package:equatable/equatable.dart';

import '../../domain/entities/platform_report.dart';

/// View status for the reports feature.
enum ReportsStatus { initial, loading, success, failure }

/// View state for the reports feature.
class ReportsState extends Equatable {
  /// Creates the state.
  const ReportsState({
    this.status = ReportsStatus.initial,
    this.items = const <PlatformReport>[],
    this.errorMessage,
  });

  /// Current status.
  final ReportsStatus status;

  /// Loaded PlatformReports.
  final List<PlatformReport> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  ReportsState copyWith({
    ReportsStatus? status,
    List<PlatformReport>? items,
    String? errorMessage,
  }) =>
      ReportsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
