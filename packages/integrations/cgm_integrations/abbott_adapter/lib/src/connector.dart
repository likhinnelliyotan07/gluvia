import 'package:cgm_core/cgm_core.dart';

/// Placeholder connector for Abbott (FreeStyle Libre) devices.
///
/// TODO(abbott): implement against the vendor's public integration once
/// available; until then every operation is a safe no-op.
class AbbottCgmConnector implements CgmDeviceConnector {
  /// Creates the connector.
  const AbbottCgmConnector();

  @override
  CgmVendorDescriptor get descriptor => CgmVendorDescriptor(
        vendorId: 'abbott',
        displayName: 'Abbott (FreeStyle Libre)',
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
