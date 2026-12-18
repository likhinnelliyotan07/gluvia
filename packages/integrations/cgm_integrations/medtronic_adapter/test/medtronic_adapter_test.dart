import 'package:flutter_test/flutter_test.dart';
import 'package:medtronic_adapter/medtronic_adapter.dart';

void main() {
  test('descriptor identifies the vendor', () {
    const connector = MedtronicCgmConnector();
    expect(connector.descriptor.vendorId, 'medtronic');
    expect(connector.descriptor.displayName, 'Medtronic');
  });

  test('placeholder operations are safe no-ops', () async {
    const connector = MedtronicCgmConnector();
    expect(await connector.connect(), isFalse);
    expect(
      await connector.fetchRecentReadings(
        window: const Duration(hours: 1),
      ),
      isEmpty,
    );
  });
}
