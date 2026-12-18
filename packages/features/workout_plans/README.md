# workout_plans

Shared workout plans feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `WorkoutPlan` entity, `WorkoutPlansRepository` contract, use cases (`GetWorkoutPlans`, `CreateWorkoutPlan`).
- Data: remote/local data source contracts with dummy implementations and `WorkoutPlansRepositoryImpl` (remote-first with local fallback).
- Presentation: `WorkoutPlansCubit`/`WorkoutPlansState` view model and the `WorkoutPlanCard` widget.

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

