import 'package:flutter_test/flutter_test.dart';
import 'package:notification_integration/notification_integration.dart';

void main() {
  test('payload equality covers routing fields', () {
    const left = NotificationPayload(
      category: NotificationCategory.appointment,
      title: 'Reminder',
      body: 'Upcoming appointment',
    );
    const right = NotificationPayload(
      category: NotificationCategory.appointment,
      title: 'Reminder',
      body: 'Upcoming appointment',
    );
    expect(left, right);
  });

  test('dummy dispatcher is a safe no-op', () async {
    const dispatcher = DummyNotificationDispatcher();
    await dispatcher.initialize();
    await dispatcher.requestPermissions();
    await dispatcher.dispatch(
      const NotificationPayload(
        category: NotificationCategory.message,
        title: 't',
        body: 'b',
      ),
    );
  });
}
