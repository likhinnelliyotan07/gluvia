import 'package:glcore/glcore.dart';

import '../entities/chat_message.dart';
import '../repositories/messaging_repository.dart';

/// Loads the list of Messages.
class GetMessages extends UseCase<List<ChatMessage>, NoParams> {
  /// Creates the use case.
  GetMessages(this._repository);

  final MessagingRepository _repository;

  @override
  Future<List<ChatMessage>> call(NoParams params) => _repository.getMessages();
}
