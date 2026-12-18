# messaging

Shared messaging feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `ChatMessage` entity, `MessagingRepository` contract, use cases (`GetMessages`, `SendMessage`).
- Data: remote/local data source contracts with dummy implementations and `MessagingRepositoryImpl` (remote-first with local fallback).
- Presentation: `MessagingCubit`/`MessagingState` view model and the `ChatMessageCard` widget.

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

