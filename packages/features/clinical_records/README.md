# clinical_records

Shared clinical records feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `ClinicalRecord` entity, `ClinicalRecordsRepository` contract, use cases (`GetClinicalRecords`, `SaveClinicalRecord`).
- Data: remote/local data source contracts with dummy implementations and `ClinicalRecordsRepositoryImpl` (remote-first with local fallback).
- Presentation: `ClinicalRecordsCubit`/`ClinicalRecordsState` view model and the `ClinicalRecordCard` widget.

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

