import 'package:get_it/get_it.dart';

import '../contracts/notification_dispatcher.dart';
import '../dispatchers/dummy_notification_dispatcher.dart';

/// Registers the notification integration.
void registerNotificationIntegration(GetIt getIt) {
  getIt.registerLazySingleton<NotificationDispatcher>(
    DummyNotificationDispatcher.new,
  );
}
