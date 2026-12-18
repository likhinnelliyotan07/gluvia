import '../entities/video_participant.dart';
import '../entities/video_room.dart';

/// Contract for video call providers.
abstract class VideoCallProvider {
  /// Provider identifier (e.g. `dummy`, `livekit`).
  String get providerId;

  /// Creates a room hosted by [hostId].
  Future<VideoRoom> createRoom({required String hostId});

  /// Joins a room as [participant].
  Future<void> joinRoom(VideoParticipant participant);
}
