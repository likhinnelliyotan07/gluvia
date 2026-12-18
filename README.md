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

## Prerequisites & Flutter Installation

- **Flutter SDK** (includes Dart >= 3.6; tested on Flutter 3.47+ / Dart 3.13+)
- **Melos** (`dart pub global activate melos`)

### 1. Install Flutter (macOS, Windows, Linux)

- **macOS:**
  ```bash
  brew install --cask flutter
  ```
- **Windows (PowerShell):**
  ```powershell
  winget install --id Google.Flutter -e
  ```
  *(Or download the SDK zip from [docs.flutter.dev/get-started/install/windows](https://docs.flutter.dev/get-started/install/windows) and add `C:\src\flutter\bin` to User `Path`.)*
- **Linux (Ubuntu/Debian):**
  ```bash
  sudo snap install flutter --classic
  ```
  *(Or extract the Flutter tar.xz from [docs.flutter.dev/get-started/install/linux](https://docs.flutter.dev/get-started/install/linux) and add `flutter/bin` to `PATH`.)*

Verify installation on any OS:

```bash
flutter doctor
```

### 2. Add Dart Pub Cache to PATH (for `melos`)

- **macOS / Linux (`~/.zshrc` or `~/.bashrc`):**
  ```bash
  export PATH="$PATH:$HOME/.pub-cache/bin"
  source ~/.zshrc   # or: source ~/.bashrc
  ```
- **Windows (PowerShell):**
  Add `%LOCALAPPDATA%\Pub\Cache\bin` to your User `Path` environment variable, then restart your terminal.

### 3. Device & Platform Setup (Web, Android, iOS, Desktop)

- **Web (macOS, Windows, Linux):**
  - Install Google Chrome (or Edge on Windows) and verify with `flutter devices`.
- **Android (macOS, Windows, Linux):**
  - Install Android Studio + Android SDK & Command-line Tools.
  - Accept licenses and verify emulators/devices:
    ```bash
    flutter doctor --android-licenses
    flutter emulators
    ```
- **iOS (macOS only):**
  ```bash
  sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
  sudo xcodebuild -runFirstLaunch
  cd apps/patientapp/ios && pod install   # repeat for doctorapp / coachapp if needed
  open -a Simulator
  ```
- **Desktop (optional):**
  - **macOS:** Xcode (already covered above).
  - **Windows:** Visual Studio with *Desktop development with C++* workload.
  - **Linux:** `sudo apt-get install -y clang cmake ninja-build pkg-config libgtk-3-dev`

### 4. One-Command Monorepo + `.env` Setup

From the repository root (**macOS / Linux / Git Bash on Windows**):

```bash
chmod +x scripts/monorepo.sh scripts/bootstrap.sh scripts/check.sh scripts/run_app.sh
./scripts/monorepo.sh setup
```

*(On Windows PowerShell without Git Bash, run manually:)*

```powershell
dart pub global activate melos
copy apps\patientapp\.env.example apps\patientapp\.env
copy apps\doctorapp\.env.example apps\doctorapp\.env
copy apps\coachapp\.env.example apps\coachapp\.env
flutter pub get
melos run gen:l10n
```

`./scripts/monorepo.sh setup` automatically:
1. Checks `flutter` & `dart`
2. Installs `melos` if missing
3. Copies `.env.example` → `.env` for `patientapp`, `doctorapp`, and `coachapp` (if `.env` does not exist)
4. Runs `flutter pub get` across the workspace
5. Runs `flutter gen-l10n` for all three apps

Or manually with Melos:

```bash
melos bootstrap
melos run gen:l10n
```

## Monorepo Runner (`scripts/monorepo.sh`) & Common Commands

Run all checks together (`pub get` + `gen-l10n` + `format` + `analyze` + `test`):

```bash
./scripts/monorepo.sh
# or: melos run all
```

| Command | Purpose |
|---|---|
| `./scripts/monorepo.sh setup` | First-time setup (Melos, `.env`, `pub get`, `gen-l10n`) |
| `./scripts/monorepo.sh` (or `all`) | Run `pub get`, `gen-l10n`, `format`, `analyze`, and `test` |
| `./scripts/monorepo.sh get` | Run `flutter pub get` across workspace |
| `./scripts/monorepo.sh l10n` | Generate localization classes (`flutter gen-l10n`) for all apps |
| `./scripts/monorepo.sh format` | Format all Dart sources (`apps/` and `packages/`) |
| `./scripts/monorepo.sh format-check` | Verify formatting without modifying files (CI mode) |
| `./scripts/monorepo.sh analyze` | Run `dart analyze --fatal-infos .` |
| `./scripts/monorepo.sh test` | Run `flutter test` in every package/app with tests |
| `./scripts/monorepo.sh web` | Build `--release` web bundles for all 3 apps |
| `./scripts/monorepo.sh clean` | Clean all packages/apps and re-run `flutter pub get` |
| `./scripts/run_app.sh patient\|doctor\|coach` | Run Patient (`MyHealth`), Doctor (`CarePro`), or Coach/Admin (`TeamWell`) |
| `melos run build:web:all` | Build web releases for all three apps |

### Running Apps Directly (e.g. Web in Chrome)

```bash
cd apps/patientapp && flutter run -d chrome
cd apps/doctorapp && flutter run -d chrome
cd apps/coachapp && flutter run -d chrome
```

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
# Local setup: copy the committed template for each app (done automatically by `./scripts/monorepo.sh setup`).
cp apps/patientapp/.env.example apps/patientapp/.env
cp apps/doctorapp/.env.example apps/doctorapp/.env
cp apps/coachapp/.env.example apps/coachapp/.env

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

## Themes, Dimensions & Multilingual JSONs

- **Dimensions**: File-driven via `assets/dimensions/dimensions.json` (`GlDimensions` in `gldesign`).
- **Themes**: Named JSON files in each app's `assets/themes/` (`myhealth_light.json`, `carepro_light.json`, `teamwell_light.json`, and `*_dark.json`), parsed by `GlJsonThemeLoader`.
- **Multilingual (`en`, `hi`, `ml`)**: JSON localization files in `assets/l10n/{en,hi,ml}.json` (`GlJsonLocalizations`), alongside ARB files in `lib/src/l10n/`.

## CI/CD Workflows

- **CI (`.github/workflows/ci.yml`)**: Runs on `push` / `pull_request` to `main` and `develop` — executes `flutter pub get`, `gen:l10n`, `format:check`, `dart analyze --fatal-infos .`, and `melos run test`.
- **CD Web Release (`.github/workflows/release-web.yml`)**: Triggers on `push` to `main`, `v*` tags, or `workflow_dispatch` — verifies checks, builds release web bundles for `patientapp`, `doctorapp`, and `coachapp`, attaches `<app>-web.zip` to a GitHub Release, and deploys all three web apps to GitHub Pages (`/patient/`, `/doctor/`, `/coach/`).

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
