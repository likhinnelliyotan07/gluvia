import 'package:flutter_test/flutter_test.dart';
import 'package:notifications/notifications.dart';

class _FakeRemoteDatasource implements NotificationsRemoteDatasource {
  @override
  Future<List<AppNotificationModel>> fetchNotifications() async =>
      <AppNotificationModel>[
        AppNotificationModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        AppNotificationModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> markNotificationRead(AppNotificationModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = NotificationsRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: NotificationsLocalDatasourceImpl(),
    );
    final items = await repository.getNotifications();
    expect(items, hasLength(2));
    expect(items.first, isA<AppNotification>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = NotificationsCubit(
      repository: NotificationsRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: NotificationsLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, NotificationsStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}
