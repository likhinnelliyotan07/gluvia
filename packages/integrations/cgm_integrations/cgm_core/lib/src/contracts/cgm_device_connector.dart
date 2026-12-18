import '../entities/cgm_raw_reading.dart';
import '../entities/cgm_vendor_descriptor.dart';

/// Contract every CGM vendor adapter implements.
abstract class CgmDeviceConnector {
  /// Descriptor identifying this vendor.
  CgmVendorDescriptor get descriptor;

  /// Attempts to connect; returns whether it succeeded.
  Future<bool> connect();

  /// Disconnects the device.
  Future<void> disconnect();

  /// Live reading stream (only when realtime streaming is supported).
  Stream<CgmRawReading> startRealtimeSession();

  /// Bulk download of readings within [window].
  Future<List<CgmRawReading>> fetchRecentReadings({required Duration window});
}
