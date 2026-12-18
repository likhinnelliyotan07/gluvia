import 'package:equatable/equatable.dart';

/// Pagination metadata DTO.
class PaginationMeta extends Equatable {
  /// Creates pagination metadata.
  const PaginationMeta({
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });

  /// Deserializes from JSON.
  factory PaginationMeta.fromJson(Map<String, dynamic> json) => PaginationMeta(
        page: json['page'] as int,
        pageSize: json['page_size'] as int,
        totalCount: json['total_count'] as int,
      );

  /// Current page (1-based).
  final int page;

  /// Items per page.
  final int pageSize;

  /// Total items across pages.
  final int totalCount;

  /// Total number of pages.
  int get totalPages => pageSize == 0 ? 0 : (totalCount / pageSize).ceil();

  @override
  List<Object?> get props => [page, pageSize, totalCount];
}

/// A page of results.
class PageDto<T> extends Equatable {
  /// Creates a page DTO.
  const PageDto({required this.items, required this.meta});

  /// Items on this page.
  final List<T> items;

  /// Pagination metadata.
  final PaginationMeta meta;

  @override
  List<Object?> get props => [items, meta];
}
