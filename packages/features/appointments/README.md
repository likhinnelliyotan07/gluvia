# appointments

Shared appointments feature (Clean Architecture + MVVM).

## Responsibilities

- Domain: `Appointment` entity, `AppointmentsRepository` contract, use cases (`GetAppointments`, `BookAppointment`).
- Data: remote/local data source contracts with dummy implementations and `AppointmentsRepositoryImpl` (remote-first with local fallback).
- Presentation: `AppointmentsCubit`/`AppointmentsState` view model and the `AppointmentCard` widget.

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

