# health_tracking

Shared health tracking feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `HealthMetric` entity, `HealthTrackingRepository` contract, use cases (`GetHealthMetrics`, `RecordHealthMetric`).
- Data: remote/local data source contracts with dummy implementations and `HealthTrackingRepositoryImpl` (remote-first with local fallback).
- Presentation: `HealthTrackingCubit`/`HealthTrackingState` view model and the `HealthMetricCard` widget.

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

