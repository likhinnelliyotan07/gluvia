# cgm

Shared CGM (continuous glucose monitoring) feature: glucose readings, device management and connection flows across all apps.

## Responsibilities

- Domain: `GlucoseReading`, `CgmDevice`, `CgmRepository`, use cases (`GetLatestGlucose`, `GetGlucoseHistory`, `ConnectCgmDevice`).
- Data: remote/local data sources with dummy implementations and `CgmRepositoryImpl`.
- Presentation: `CgmCubit`/`CgmState` plus the `GlucoseChart`, `GlucoseSummaryCard` and `DeviceStatusCard` widgets.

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

