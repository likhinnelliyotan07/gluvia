import 'package:glcore/glcore.dart';

/// A single glucose measurement in mg/dL.
class GlucoseReading extends BaseEntity {
  /// Creates a reading.
  const GlucoseReading({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required this.valueMgDl,
    required this.recordedAt,
    required this.deviceId,
  });

  /// Measured glucose value (mg/dL).
  final double valueMgDl;

  /// When the sensor recorded the value.
  final DateTime recordedAt;

  /// Source device identifier.
  final String deviceId;

  /// Categorizes the value using placeholder thresholds.
  GlucoseRange get range => GlucoseRange.fromValue(valueMgDl);

  @override
  List<Object?> get props => [...super.props, valueMgDl, recordedAt, deviceId];
}

/// Glucose range buckets (sample thresholds; not clinical guidance).
enum GlucoseRange {
  /// Below the low threshold.
  low,

  /// Within the target range.
  inRange,

  /// Above the high threshold.
  high;

  /// Resolves a range from a mg/dL value.
  static GlucoseRange fromValue(double valueMgDl) {
    if (valueMgDl < lowThresholdMgDl) return GlucoseRange.low;
    if (valueMgDl > highThresholdMgDl) return GlucoseRange.high;
    return GlucoseRange.inRange;
  }
}

/// Sample low threshold in mg/dL.
const double lowThresholdMgDl = 70;

/// Sample high threshold in mg/dL.
const double highThresholdMgDl = 180;
