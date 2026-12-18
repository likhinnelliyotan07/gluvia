/// String helpers.
extension GlStringX on String {
  /// Whether this string contains only whitespace.
  bool get isBlank => trim().isEmpty;

  /// Returns [fallback] when this string is blank.
  String ifBlank(String fallback) => isBlank ? fallback : this;

  /// Capitalizes the first letter of each word.
  String titleCased() => split(' ')
      .where((word) => word.isNotEmpty)
      .map(
        (word) => word.length == 1
            ? word.toUpperCase()
            : word[0].toUpperCase() + word.substring(1),
      )
      .join(' ');
}
