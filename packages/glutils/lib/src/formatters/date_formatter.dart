import 'package:intl/intl.dart';

/// Locale-aware date/time formatting helpers.
abstract final class GlDateFormatter {
  /// Formats [value] with [pattern] for [locale], falling back to the
  /// default locale when data is unavailable.
  static String formatDate(
    DateTime value, {
    String pattern = 'yMMMd',
    String locale = 'en_US',
  }) {
    try {
      return DateFormat(pattern, locale).format(value);
    } on Exception {
      return DateFormat(pattern).format(value);
    }
  }

  /// Formats a locale-aware time (e.g. 5:30 PM / 17:30).
  static String formatTime(DateTime value, {String locale = 'en_US'}) =>
      formatDate(value, pattern: 'jm', locale: locale);
}
