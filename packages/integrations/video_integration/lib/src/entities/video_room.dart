import 'package:equatable/equatable.dart';

/// A consultation video room.
class VideoRoom extends Equatable {
  /// Creates a room.
  const VideoRoom({required this.roomId, required this.hostId});

  /// Room identifier.
  final String roomId;

  /// Hosting participant id.
  final String hostId;

  @override
  List<Object?> get props => [roomId, hostId];
}
