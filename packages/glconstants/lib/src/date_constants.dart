/// Date/time related constants.
abstract final class DateConstants {
  /// Short date pattern (intl).
  static const String shortDatePattern = 'yMMMd';

  /// Locale-aware time pattern (intl).
  static const String timePattern = 'jm';

  /// Default CGM history window.
  static const Duration glucoseHistoryWindow = Duration(hours: 24);

  /// Appointment reminder lead time.
  static const Duration appointmentReminderLead = Duration(hours: 1);

  /// Days per week.
  static const int daysPerWeek = 7;
}
