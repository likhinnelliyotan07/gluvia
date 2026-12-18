import '../contracts/video_call_provider.dart';

/// Registry of video call providers.
class VideoProviderRegistry {
  final Map<String, VideoCallProvider> _providers =
      <String, VideoCallProvider>{};

  /// Registers a provider by its provider id.
  void register(VideoCallProvider provider) {
    _providers[provider.providerId] = provider;
  }

  /// Looks a provider up by id.
  VideoCallProvider? providerFor(String providerId) => _providers[providerId];

  /// All registered provider ids.
  List<String> get availableProviders =>
      _providers.keys.toList(growable: false);
}
