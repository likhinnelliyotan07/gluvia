import 'package:glcore/glcore.dart';

/// A CGM sensor/transmitter registered for a patient.
class CgmDevice extends BaseEntity {
  /// Creates a device.
  const CgmDevice({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required this.vendorId,
    required this.modelName,
    required this.status,
    this.sensorSerial,
    this.batteryPercent,
  });

  /// Vendor identifier (see cgm_integrations/cgm_core).
  final String vendorId;

  /// Device model name (data, not UI copy).
  final String modelName;

  /// Connection status.
  final CgmDeviceStatus status;

  /// Sensor serial number, when known.
  final String? sensorSerial;

  /// Remaining battery percentage, when known.
  final int? batteryPercent;

  @override
  List<Object?> get props => [
        ...super.props,
        vendorId,
        modelName,
        status,
        sensorSerial,
        batteryPercent,
      ];
}

/// Connection lifecycle of a CGM device.
enum CgmDeviceStatus { disconnected, connected, syncing }
