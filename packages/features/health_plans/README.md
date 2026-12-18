# health_plans

Shared health plans feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `HealthPlan` entity, `HealthPlansRepository` contract, use cases (`GetHealthPlans`, `CreateHealthPlan`).
- Data: remote/local data source contracts with dummy implementations and `HealthPlansRepositoryImpl` (remote-first with local fallback).
- Presentation: `HealthPlansCubit`/`HealthPlansState` view model and the `HealthPlanCard` widget.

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

