import 'package:flutter_test/flutter_test.dart';
import 'package:abbott_adapter/abbott_adapter.dart';

void main() {
  test('descriptor identifies the vendor', () {
    const connector = AbbottCgmConnector();
    expect(connector.descriptor.vendorId, 'abbott');
    expect(connector.descriptor.displayName, 'Abbott (FreeStyle Libre)');
  });

  test('placeholder operations are safe no-ops', () async {
    const connector = AbbottCgmConnector();
    expect(await connector.connect(), isFalse);
    expect(
      await connector.fetchRecentReadings(
        window: const Duration(hours: 1),
      ),
      isEmpty,
    );
  });
}
