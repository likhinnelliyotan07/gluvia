# reports

Shared reports feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `HealthReport` entity, `ReportsRepository` contract, use cases (`GetReports`, `ExportReport`).
- Data: remote/local data source contracts with dummy implementations and `ReportsRepositoryImpl` (remote-first with local fallback).
- Presentation: `ReportsCubit`/`ReportsState` view model and the `HealthReportCard` widget.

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

