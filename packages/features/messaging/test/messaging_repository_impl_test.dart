import 'package:flutter_test/flutter_test.dart';
import 'package:messaging/messaging.dart';

class _FakeRemoteDatasource implements MessagingRemoteDatasource {
  @override
  Future<List<ChatMessageModel>> fetchMessages() async => <ChatMessageModel>[
        ChatMessageModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        ChatMessageModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> sendMessage(ChatMessageModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = MessagingRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: MessagingLocalDatasourceImpl(),
    );
    final items = await repository.getMessages();
    expect(items, hasLength(2));
    expect(items.first, isA<ChatMessage>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = MessagingCubit(
      repository: MessagingRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: MessagingLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, MessagingStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}
