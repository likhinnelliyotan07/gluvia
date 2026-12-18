# notifications

Shared notifications feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `AppNotification` entity, `NotificationsRepository` contract, use cases (`GetNotifications`, `MarkNotificationRead`).
- Data: remote/local data source contracts with dummy implementations and `NotificationsRepositoryImpl` (remote-first with local fallback).
- Presentation: `NotificationsCubit`/`NotificationsState` view model and the `AppNotificationCard` widget.

## Dependencies

- `glcore`
- `glconstants`
- `gldesign`
- `glui`
- `glutils`
- `glnetwork`
- `flutter_bloc`
- `equatable`

Dependency direction: this package must never depend on applications or feature packages.

All implementations are scaffolding placeholders with `TODO` markers; no production business logic is included.

