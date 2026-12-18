/// DateTime helpers.
extension GlDateTimeX on DateTime {
  /// Whether this date is the same calendar day as today.
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Midnight of this date.
  DateTime get startOfDay => DateTime(year, month, day);

  /// Last instant of this date.
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);
}
