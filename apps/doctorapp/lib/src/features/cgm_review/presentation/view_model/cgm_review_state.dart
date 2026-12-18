import 'package:equatable/equatable.dart';

import '../../domain/entities/cgm_review_report.dart';

/// View status for the cgm_review feature.
enum CgmReviewStatus { initial, loading, success, failure }

/// View state for the cgm_review feature.
class CgmReviewState extends Equatable {
  /// Creates the state.
  const CgmReviewState({
    this.status = CgmReviewStatus.initial,
    this.items = const <CgmReviewReport>[],
    this.errorMessage,
  });

  /// Current status.
  final CgmReviewStatus status;

  /// Loaded CgmReviewReports.
  final List<CgmReviewReport> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  CgmReviewState copyWith({
    CgmReviewStatus? status,
    List<CgmReviewReport>? items,
    String? errorMessage,
  }) =>
      CgmReviewState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
