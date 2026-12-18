# meal_plans

Shared meal plans feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `MealPlan` entity, `MealPlansRepository` contract, use cases (`GetMealPlans`, `CreateMealPlan`).
- Data: remote/local data source contracts with dummy implementations and `MealPlansRepositoryImpl` (remote-first with local fallback).
- Presentation: `MealPlansCubit`/`MealPlansState` view model and the `MealPlanCard` widget.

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

