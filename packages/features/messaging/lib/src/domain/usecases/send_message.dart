import 'package:glcore/glcore.dart';

import '../entities/chat_message.dart';
import '../repositories/messaging_repository.dart';

/// SendMessage.
class SendMessage extends UseCase<void, ChatMessage> {
  /// Creates the use case.
  SendMessage(this._repository);

  final MessagingRepository _repository;

  @override
  Future<void> call(ChatMessage params) => _repository.sendMessage(params);
}
