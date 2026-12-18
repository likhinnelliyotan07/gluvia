import 'package:cgm_core/cgm_core.dart';

/// Placeholder connector for Dexcom devices.
///
/// TODO(dexcom): implement against the vendor's public integration once
/// available; until then every operation is a safe no-op.
class DexcomCgmConnector implements CgmDeviceConnector {
  /// Creates the connector.
  const DexcomCgmConnector();

  @override
  CgmVendorDescriptor get descriptor => CgmVendorDescriptor(
        vendorId: 'dexcom',
        displayName: 'Dexcom',
        capabilities: const CgmCapabilities({
          CgmCapability.realtimeStreaming,
          CgmCapability.historicalSync,
        }),
      );

  @override
  Future<bool> connect() async => false;

  @override
  Future<void> disconnect() async {}

  @override
  Stream<CgmRawReading> startRealtimeSession() => const Stream.empty();

  @override
  Future<List<CgmRawReading>> fetchRecentReadings({
    required Duration window,
  }) async =>
      const <CgmRawReading>[];
}
