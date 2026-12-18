/// Validation thresholds and patterns.
abstract final class ValidationConstants {
  /// Minimum password length.
  static const int passwordMinLength = 8;

  /// Maximum password length.
  static const int passwordMaxLength = 128;

  /// Minimum name length.
  static const int nameMinLength = 2;

  /// Maximum note length.
  static const int notesMaxLength = 2000;

  /// Maximum list page size.
  static const int maxPageSize = 100;

  /// Email pattern (source of truth for [glutils] validators).
  static const String emailPattern = r'^[\w.+-]+@([\w-]+\.)+[\w-]{2,}$';
}
