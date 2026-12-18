import '../extensions/date_time_extensions.dart';

/// Date helpers shared across features.
abstract final class GlDateUtils {
  /// Midnight of the week containing [date].
  static DateTime startOfWeek(
    DateTime date, {
    int weekStartsOn = DateTime.monday,
  }) {
    final offset = ((date.weekday - weekStartsOn) % 7 + 7) % 7;
    return DateTime(date.year, date.month, date.day - offset);
  }

  /// Midnight of the month containing [date].
  static DateTime startOfMonth(DateTime date) =>
      DateTime(date.year, date.month);

  /// The last [days] days ending at [from] (inclusive), oldest first.
  static List<DateTime> lastNDays(int days, {DateTime? from}) {
    final end = (from ?? DateTime.now()).startOfDay;
    return List<DateTime>.generate(
      days,
      (index) => end.subtract(Duration(days: days - 1 - index)),
    );
  }
}
