import '../contracts/video_call_provider.dart';
import '../entities/video_participant.dart';
import '../entities/video_room.dart';

/// Placeholder video provider.
///
/// TODO(video): implement against a real provider (e.g. LiveKit/Daily);
/// until then operations throw so no call flow can be mistaken for
/// production behavior.
class DummyVideoCallProvider implements VideoCallProvider {
  /// Creates the provider.
  const DummyVideoCallProvider();

  @override
  String get providerId => 'dummy';

  @override
  Future<VideoRoom> createRoom({required String hostId}) async {
    throw UnimplementedError('Video provider is not implemented yet');
  }

  @override
  Future<void> joinRoom(VideoParticipant participant) async {
    throw UnimplementedError('Video provider is not implemented yet');
  }
}
