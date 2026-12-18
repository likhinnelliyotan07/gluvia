# patient_management

Shared patient management feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `PatientProfile` entity, `PatientManagementRepository` contract, use cases (`GetPatientProfiles`, `SavePatientProfile`).
- Data: remote/local data source contracts with dummy implementations and `PatientManagementRepositoryImpl` (remote-first with local fallback).
- Presentation: `PatientManagementCubit`/`PatientManagementState` view model and the `PatientProfileCard` widget.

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

