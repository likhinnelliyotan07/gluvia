# Gluvia Monorepo

Gluvia is a diabetes-care platform built as a Flutter monorepo with three
independently deployable applications and a shared package ecosystem.

| Application | Product name | Package |
|---|---|---|
| Patient app | Gluvia Connect | `apps/patientapp` |
| Doctor app | Gluvia Clinical | `apps/doctorapp` |
| Coach + Admin app | Gluvia Care | `apps/coachapp` |

Architecture: Flutter/Dart monorepo (Melos + pub workspaces), Clean
Architecture, MVVM with Cubit/BLoC, repository pattern, feature-first
modularity, GetIt for dependency injection, GoRouter for navigation,
Supabase as backend infrastructure, and one centralized design system
(`gldesign` + `glui`).

## Repository layout

```text
gluvia/
├── apps/                  # Three independently deployable Flutter apps
│   ├── patientapp/        # Gluvia Connect
│   ├── doctorapp/         # Gluvia Clinical
│   └── coachapp/          # Gluvia Care
├── packages/              # Shared Dart packages
│   ├── gldesign/          # Design tokens, styles, themes (single source of truth)
│   ├── glui/              # Reusable UI component library (consumes gldesign)
│   ├── glconstants/       # Shared static constants and enums (no secrets)
│   ├── glcore/            # Errors, failures, Result, UseCase, base classes
│   ├── glnetwork/         # HTTP client, interceptors, network info
│   ├── glauth/            # Authentication contracts + session/permissions
│   ├── glmodels/          # Cross-feature user/profile models and DTOs
│   ├── glstorage/         # Secure storage, local storage, cache, preferences
│   ├── glutils/           # Formatters, validators, extensions, logging
│   ├── features/          # Shared feature packages (data/domain/presentation)
│   │   ├── patient_management/  ├── cgm/  ├── appointments/
│   │   ├── clinical_records/    ├── prescriptions/
│   │   ├── health_tracking/     ├── health_plans/
│   │   ├── meal_plans/          ├── workout_plans/
│   │   ├── messaging/           ├── video_consultation/
│   │   └── notifications/       └── reports/
│   └── integrations/      # Provider-neutral integration packages
│       ├── supabase_integration/
│       ├── cgm_integrations/ (cgm_core + abbott/dexcom/medtronic adapters)
│       ├── video_integration/
│       └── notification_integration/
├── backend/               # Placeholder for API, workers, integrations
├── supabase/              # Migrations, edge functions, seeds, tests, config
├── docs/                  # Architecture, database, design, security docs
├── scripts/               # Helper shell scripts
├── pubspec.yaml           # Pub workspace root + Melos configuration
└── melos.yaml             # Documentation pointer (Melos v8 reads pubspec.yaml)
```

## Prerequisites

- Flutter SDK (Dart >= 3.6)
- Melos: `dart pub global activate melos`

## Getting started

```bash
# 1. Install dependencies and link the workspace.
melos bootstrap

# 2. Generate localization classes for the apps.
melos run gen:l10n

# 3. Run an app.
melos run app:patient   # or: cd apps/patientapp && flutter run
```

## Common commands

| Command | Purpose |
|---|---|
| `melos bootstrap` | Install/link all workspace dependencies |
| `melos run analyze` | `dart analyze` in every package |
| `melos run format` | Format all Dart sources |
| `melos run format:check` | Verify formatting (CI mode) |
| `melos run test` | `flutter test` in every package with tests |
| `melos run gen:l10n` | Generate localization classes for all apps |
| `melos run clean` | `flutter clean` in every package |
| `melos run app:patient` | Run Gluvia Connect |
| `melos run app:doctor` | Run Gluvia Clinical |
| `melos run app:coach` | Run Gluvia Care |
| `melos run build:web:patient` | Build Gluvia Connect for web |

You can also run Flutter commands directly inside `apps/<app>` — the pub
workspace keeps all packages on a single shared resolution.

## Environment configuration

Each app reads credentials from a `.env` file bundled as an asset
(`flutter_dotenv`) and caches the resolved values in platform secure
storage (`flutter_secure_storage` — Keychain/Keystore). Precedence:

1. `--dart-define` overrides (CI/production),
2. the app's bundled `.env` file (local development),
3. values cached in secure storage from a previous launch.

```bash
# Local setup: copy the committed template next to the app you run.
cp apps/patientapp/.env.example apps/patientapp/.env

# Optional overrides (win over .env):
flutter run \
  --dart-define=GLUVIA_ENV=dev \
  --dart-define=GLUVIA_SUPABASE_URL=... \
  --dart-define=GLUVIA_SUPABASE_ANON_KEY=...
```

`.env` files are gitignored; `.env.example` is the committed template. The
Supabase auth session persists in secure storage via
`SecureSupabaseLocalStorage`. See `docs/security/security_guidelines.md`
for secret-handling rules.

## Conventions (enforced via analysis and review)

1. No API calls inside build methods; data flows through Cubits.
2. No `setState` for primary application state (component-local UI state only).
3. Repository abstractions in `domain`, implementations in `data`.
4. Business logic lives in use cases / domain layers.
5. No direct Supabase calls from UI — everything goes through repositories.
6. No hardcoded API URLs, user-facing strings, or styling values.
7. Dependency injection via GetIt; never initialize dependencies in widgets.
8. Barrel files (`<package>.dart`, `<feature>.dart`) control public APIs.
9. Localized strings only through ARB files (`lib/src/l10n`) — English and
   Malayalam are supported out of the box.
10. Presentation, domain and data layers stay strictly separated.

See `docs/architecture/` for the full architecture guides.

## Status

This repository is a scaffolding foundation: every package and feature
contains compiling placeholder implementations marked with `TODO` comments.
No production business logic is included yet.

## Verified with

- `melos bootstrap` — 32 workspace packages resolved on one shared resolution
- `melos run gen:l10n` — English + Malayalam localizations generated for all apps
- `melos run format:check` — formatting clean across the workspace
- `melos run analyze` — `dart analyze` clean in all 32 packages
- `melos run test` — all unit/widget tests pass in every package
- `flutter build web` — all three applications compile end to end
