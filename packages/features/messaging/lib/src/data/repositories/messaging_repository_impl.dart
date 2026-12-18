import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/chat_message.dart';
import '../../domain/repositories/messaging_repository.dart';
import '../datasources/messaging_local_datasource.dart';
import '../datasources/messaging_remote_datasource.dart';
import '../models/chat_message_model.dart';

/// Implementation of [MessagingRepository].
class MessagingRepositoryImpl implements MessagingRepository {
  /// Creates the repository.
  MessagingRepositoryImpl({
    required MessagingRemoteDatasource remote,
    MessagingLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final MessagingRemoteDatasource _remote;
  final MessagingLocalDatasource? _local;

  @override
  Future<List<ChatMessage>> getMessages() async {
    try {
      final models = await _remote.fetchMessages();
      await _local?.cacheMessages(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached =
          await _local?.cachedMessages() ?? const <ChatMessageModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> sendMessage(ChatMessage chatMessage) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote.sendMessage(ChatMessageModel.fromEntity(chatMessage));
  }
}
