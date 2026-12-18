# prescriptions

Shared prescriptions feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `Prescription` entity, `PrescriptionsRepository` contract, use cases (`GetPrescriptions`, `IssuePrescription`).
- Data: remote/local data source contracts with dummy implementations and `PrescriptionsRepositoryImpl` (remote-first with local fallback).
- Presentation: `PrescriptionsCubit`/`PrescriptionsState` view model and the `PrescriptionCard` widget.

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

