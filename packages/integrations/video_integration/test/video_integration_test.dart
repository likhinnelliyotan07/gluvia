import 'package:flutter_test/flutter_test.dart';
import 'package:video_integration/video_integration.dart';

void main() {
  test('registry registers and resolves providers', () {
    final registry = VideoProviderRegistry()
      ..register(const DummyVideoCallProvider());
    expect(registry.availableProviders, contains('dummy'));
    expect(registry.providerFor('dummy'), isNotNull);
    expect(registry.providerFor('unknown'), isNull);
  });

  test('dummy provider refuses operations', () async {
    const provider = DummyVideoCallProvider();
    await expectLater(
      provider.createRoom(hostId: 'host'),
      throwsUnimplementedError,
    );
  });
}
