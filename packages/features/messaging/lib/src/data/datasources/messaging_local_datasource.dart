import '../models/chat_message_model.dart';

/// Local cache contract for the messaging feature.
abstract class MessagingLocalDatasource {
  /// Reads cached Messages.
  Future<List<ChatMessageModel>> cachedMessages();

  /// Caches a list of Messages.
  Future<void> cacheMessages(List<ChatMessageModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class MessagingLocalDatasourceImpl implements MessagingLocalDatasource {
  final Map<String, ChatMessageModel> _cache = <String, ChatMessageModel>{};

  @override
  Future<List<ChatMessageModel>> cachedMessages() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheMessages(List<ChatMessageModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}
