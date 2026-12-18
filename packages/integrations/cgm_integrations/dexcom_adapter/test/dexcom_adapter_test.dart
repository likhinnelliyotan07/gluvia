import 'package:flutter_test/flutter_test.dart';
import 'package:dexcom_adapter/dexcom_adapter.dart';

void main() {
  test('descriptor identifies the vendor', () {
    const connector = DexcomCgmConnector();
    expect(connector.descriptor.vendorId, 'dexcom');
    expect(connector.descriptor.displayName, 'Dexcom');
  });

  test('placeholder operations are safe no-ops', () async {
    const connector = DexcomCgmConnector();
    expect(await connector.connect(), isFalse);
    expect(
      await connector.fetchRecentReadings(
        window: const Duration(hours: 1),
      ),
      isEmpty,
    );
  });
}
