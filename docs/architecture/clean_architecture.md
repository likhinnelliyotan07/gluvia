# Clean Architecture Conventions

Every feature (shared package or app-local) is split into three layers:

```text
feature/
├── data/
│   ├── datasources/   abstract contracts + dummy implementations
│   ├── models/        JSON models extending glcore BaseModel
│   └── repositories/  repository implementations (remote-first, local fallback)
├── domain/
│   ├── entities/      pure models extending glcore BaseEntity
│   ├── repositories/  abstract repository contracts
│   └── usecases/      single-purpose use cases extending glcore UseCase
└── presentation/
    ├── view/          pages/widgets (no data fetching in build)
    ├── view_model/    Cubit + immutable state (Equatable)
    └── widgets/       reusable feature widgets
```

## Dependency rule

`presentation → domain ← data`. Presentation never imports data sources;
data implements domain contracts.

## Error handling

- Data sources throw typed exceptions (glnetwork `NetworkException`, ...).
- Repositories convert them into `glcore` `Failure` values.
- View models catch `Failure` and expose `errorMessage` in state.

## Rules of thumb

1. Entities have no JSON knowledge; models have no Flutter imports.
2. One use case per file, one responsibility per use case.
3. Cubits stay small: load + intent methods only.
4. TODO markers indicate every placeholder that needs production work.
