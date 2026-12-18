import 'package:flutter_test/flutter_test.dart';
import 'package:cgm_core/cgm_core.dart';

class _FakeConnector implements CgmDeviceConnector {
  const _FakeConnector();

  @override
  CgmVendorDescriptor get descriptor => CgmVendorDescriptor(
        vendorId: 'fake',
        displayName: 'Fake vendor',
        capabilities: CgmCapabilities(const {}),
      );

  @override
  Future<bool> connect() async => true;

  @override
  Future<void> disconnect() async {}

  @override
  Stream<CgmRawReading> startRealtimeSession() => const Stream.empty();

  @override
  Future<List<CgmRawReading>> fetchRecentReadings(
      {required Duration window}) async {
    return const <CgmRawReading>[];
  }
}

void main() {
  test('registry registers and resolves connectors', () {
    final registry = CgmAdapterRegistry()..register(const _FakeConnector());
    expect(registry.availableVendors, contains('fake'));
    expect(registry.connectorFor('fake'), isNotNull);
    expect(registry.connectorFor('unknown'), isNull);
  });

  test('factory resolves through the registry', () {
    final registry = CgmAdapterRegistry()..register(const _FakeConnector());
    final factory = CgmAdapterFactoryImpl(registry);
    expect(factory.create('fake'), isNotNull);
    expect(factory.create('unknown'), isNull);
  });
}
