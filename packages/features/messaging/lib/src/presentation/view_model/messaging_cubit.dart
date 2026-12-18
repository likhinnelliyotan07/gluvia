import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/chat_message.dart';
import '../../domain/repositories/messaging_repository.dart';
import 'messaging_state.dart';

/// View model for the messaging feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class MessagingCubit extends Cubit<MessagingState> {
  /// Creates the cubit.
  MessagingCubit({required MessagingRepository repository})
      : _repository = repository,
        super(const MessagingState());

  final MessagingRepository _repository;

  /// Loads the available Messages.
  Future<void> load() async {
    emit(state.copyWith(status: MessagingStatus.loading));
    try {
      final items = await _repository.getMessages();
      emit(state.copyWith(status: MessagingStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: MessagingStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SendMessage.
  Future<void> sendMessage(ChatMessage chatMessage) async {
    // TODO(messaging): emit progress states and reload after mutation.
    await _repository.sendMessage(chatMessage);
  }
}
