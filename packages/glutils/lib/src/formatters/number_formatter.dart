import 'package:intl/intl.dart';

/// Locale-aware number formatting helpers.
abstract final class GlNumberFormatter {
  /// Formats a decimal number with grouping.
  static String decimal(num value, {String locale = 'en_US'}) =>
      NumberFormat.decimalPattern(locale).format(value);

  /// Formats a number compactly (e.g. 1.2K).
  static String compact(num value, {String locale = 'en_US'}) =>
      NumberFormat.compact(locale: locale).format(value);

  /// Formats a percentage value.
  static String percent(double value, {String locale = 'en_US'}) =>
      NumberFormat.percentPattern(locale).format(value);
}
