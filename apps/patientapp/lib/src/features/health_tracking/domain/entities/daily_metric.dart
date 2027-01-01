import 'package:equatable/equatable.dart';

/// Types tracked in `patient_daily_metrics`.
enum MetricType {
  /// Body weight in kilograms.
  weightKg('weight_kg'),

  /// Water intake in milliliters.
  waterMl('water_ml'),

  /// Activity duration in minutes.
  activityMinutes('activity_minutes'),

  /// Step count.
  steps('steps');

  const MetricType(this.wireName);

  /// Stable name used on the wire / in storage.
  final String wireName;

  /// Resolves a [wireName] to a metric type.
  static MetricType? fromWireName(String? name) => name == null
      ? null
      : MetricType.values.where((type) => type.wireName == name).firstOrNull;
}

/// One recorded daily metric value.
class DailyMetric extends Equatable {
  /// Creates the metric.
  const DailyMetric({
    required this.type,
    required this.date,
    required this.value,
  });

  /// Metric type.
  final MetricType type;

  /// Local calendar day the value was recorded for.
  final DateTime date;

  /// Recorded value.
  final double value;

  @override
  List<Object?> get props => [type, date, value];
}

/// Recent metrics grouped for the tracking dashboard.
class DailyMetricsSnapshot extends Equatable {
  /// Creates the snapshot.
  const DailyMetricsSnapshot({this.metrics = const <DailyMetric>[]});

  /// All recently loaded metrics.
  final List<DailyMetric> metrics;

  /// Latest value recorded today, or `null`.
  double? todayValue(MetricType type) {
    final now = DateTime.now();
    final todays = metrics
        .where(
          (metric) =>
              metric.type == type &&
              metric.date.year == now.year &&
              metric.date.month == now.month &&
              metric.date.day == now.day,
        )
        .toList();
    return todays.isEmpty ? null : todays.last.value;
  }

  /// Most recently recorded value, or `null`.
  double? latestValue(MetricType type) {
    final entries = metrics.where((metric) => metric.type == type).toList();
    return entries.isEmpty ? null : entries.first.value;
  }

  /// Value recorded for [date] and [type], or `null`.
  double? valueFor(DateTime date, MetricType type) {
    final match = metrics
        .where(
          (metric) =>
              metric.type == type &&
              metric.date.year == date.year &&
              metric.date.month == date.month &&
              metric.date.day == date.day,
        )
        .toList();
    return match.isEmpty ? null : match.first.value;
  }

  /// History (oldest first) of [type] over the last [days] days.
  List<DailyMetric> history(MetricType type, {int days = 7}) {
    final cutoff = DateTime.now().subtract(Duration(days: days));
    return metrics
        .where(
          (metric) => metric.type == type && !metric.date.isBefore(cutoff),
        )
        .toList()
        .reversed
        .toList();
  }

  @override
  List<Object?> get props => [metrics];
}
