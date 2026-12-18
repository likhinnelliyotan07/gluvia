import '../models/chat_message_model.dart';

/// Remote data source contract for the messaging feature.
abstract class MessagingRemoteDatasource {
  /// Fetches the remote list of Messages.
  Future<List<ChatMessageModel>> fetchMessages();

  /// SendMessage remotely.
  Future<void> sendMessage(ChatMessageModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class MessagingRemoteDatasourceImpl implements MessagingRemoteDatasource {
  /// Creates the datasource.
  const MessagingRemoteDatasourceImpl();

  @override
  Future<List<ChatMessageModel>> fetchMessages() async {
    // TODO(data): fetch from the remote backend.
    return const <ChatMessageModel>[];
  }

  @override
  Future<void> sendMessage(ChatMessageModel model) async {
    // TODO(data): persist to the remote backend.
  }
}
