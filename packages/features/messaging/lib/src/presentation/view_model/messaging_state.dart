import 'package:equatable/equatable.dart';

import '../../domain/entities/chat_message.dart';

/// View status for the messaging feature.
enum MessagingStatus { initial, loading, success, failure }

/// View state for the messaging feature.
class MessagingState extends Equatable {
  /// Creates the state.
  const MessagingState({
    this.status = MessagingStatus.initial,
    this.items = const <ChatMessage>[],
    this.errorMessage,
  });

  /// Current status.
  final MessagingStatus status;

  /// Loaded Messages.
  final List<ChatMessage> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  MessagingState copyWith({
    MessagingStatus? status,
    List<ChatMessage>? items,
    String? errorMessage,
  }) =>
      MessagingState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
