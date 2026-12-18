import 'package:equatable/equatable.dart';

/// A raw reading emitted by a vendor adapter, before normalization.
class CgmRawReading extends Equatable {
  /// Creates a reading.
  const CgmRawReading({
    required this.vendorId,
    required this.deviceSerial,
    required this.recordedAt,
    required this.valueMgDl,
  });

  /// Vendor identifier.
  final String vendorId;

  /// Device serial.
  final String deviceSerial;

  /// When the sensor recorded the value.
  final DateTime recordedAt;

  /// Glucose value in mg/dL.
  final double valueMgDl;

  @override
  List<Object?> get props => [vendorId, deviceSerial, recordedAt, valueMgDl];
}
