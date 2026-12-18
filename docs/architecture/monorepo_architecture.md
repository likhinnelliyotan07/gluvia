# Monorepo Architecture

## Layout

```text
gluvia/
├── apps/        patientapp (Gluvia Connect), doctorapp (Gluvia Clinical),
│                coachapp (Gluvia Care)
├── packages/    shared packages (design, UI, core, network, storage, ...)
│   ├── features/     shared feature packages (data/domain/presentation)
│   └── integrations/ provider-neutral integration packages
├── backend/     server-side placeholders
├── supabase/    migrations, functions, seeds, tests
├── docs/        architecture documentation
└── scripts/     helper scripts
```

## Tooling

- **Pub workspaces**: the root `pubspec.yaml` lists every workspace member;
  a single `pubspec.lock`/package_config resolves all packages.
- **Melos v8**: configuration lives under `melos:` in the root pubspec;
  `melos.yaml` is a documentation pointer only.
- **Local dependencies**: workspace members depend on each other via path
  dependencies, which the workspace resolves to the local sources.

## Applications

Each app is independently deployable with its own Android/iOS/web project,
entry point, DI graph, router, feature set and ARB translations. Apps never
share navigation or screens.

## Shared features vs app features

- `packages/features/*` own domain + data for cross-app capabilities
  (appointments, messaging, CGM, ...).
- App features under `lib/src/features/` are either app-specific (full
  Clean Architecture stack) or thin composition layers over shared feature
  packages (view + view model wiring only).
