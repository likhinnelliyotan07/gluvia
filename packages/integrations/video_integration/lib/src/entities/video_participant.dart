import 'package:equatable/equatable.dart';

/// A participant in a consultation call.
class VideoParticipant extends Equatable {
  /// Creates a participant.
  const VideoParticipant({required this.participantId, required this.roomId});

  /// Participant identifier.
  final String participantId;

  /// Room the participant joins.
  final String roomId;

  @override
  List<Object?> get props => [participantId, roomId];
}
