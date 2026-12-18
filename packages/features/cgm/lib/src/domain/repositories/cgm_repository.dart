import '../entities/cgm_device.dart';
import '../entities/glucose_reading.dart';

/// Contract for CGM data access and device management.
abstract class CgmRepository {
  /// Latest reading for [deviceId], if any.
  Future<GlucoseReading?> getLatestGlucose({required String deviceId});

  /// Readings for [deviceId] since [since].
  Future<List<GlucoseReading>> getGlucoseHistory({
    required String deviceId,
    required DateTime since,
  });

  /// Devices registered for the current patient.
  Future<List<CgmDevice>> getDevices();

  /// Registers/connects a device for the current patient.
  Future<void> connectCgmDevice(CgmDevice device);
}
