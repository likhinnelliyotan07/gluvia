import '../entities/chat_message.dart';

/// Contract for the messaging repository.
abstract class MessagingRepository {
  /// Loads the available Messages.
  Future<List<ChatMessage>> getMessages();

  /// SendMessage.
  Future<void> sendMessage(ChatMessage chatMessage);
}
