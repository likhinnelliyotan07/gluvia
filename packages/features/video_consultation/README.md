# video_consultation

Shared video consultation feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `ConsultationCall` entity, `VideoConsultationRepository` contract, use cases (`GetConsultationCalls`, `StartConsultationCall`).
- Data: remote/local data source contracts with dummy implementations and `VideoConsultationRepositoryImpl` (remote-first with local fallback).
- Presentation: `VideoConsultationCubit`/`VideoConsultationState` view model and the `ConsultationCallCard` widget.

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

