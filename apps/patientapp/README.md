# Gluvia Connect (`patientapp`)

Patient application of the Gluvia platform.

## Structure

```text
lib/
├── main.dart                    # Independent entry point
└── src/
    ├── app/                     # App widget, router, theme, initializer, config
    ├── core/                    # DI, routing guards, config, extensions, errors
    ├── l10n/                    # English + Malayalam ARB files (generated)
    ├── shell/                   # Responsive navigation shell + dashboard layout
    └── features/                # App features (full or shared-composition)
```

## Features

- `dashboard` (app-specific, full Clean Architecture stack)
- `onboarding` (app-specific, full Clean Architecture stack)
- `care_team` (app-specific, full Clean Architecture stack)
- `food_diary` (app-specific, full Clean Architecture stack)
- `activity_tracking` (app-specific, full Clean Architecture stack)
- `profile` (app-specific, full Clean Architecture stack)
- `settings` (app-specific, full Clean Architecture stack)
- `cgm` (composes the shared `cgm` package)
- `glucose_reports` (composes the shared `reports` package)
- `health_tracking` (composes the shared `health_tracking` package)
- `appointments` (composes the shared `appointments` package)
- `health_plans` (composes the shared `health_plans` package)
- `meal_plans` (composes the shared `meal_plans` package)
- `workout_plans` (composes the shared `workout_plans` package)
- `messaging` (composes the shared `messaging` package)
- `video_consultation` (composes the shared `video_consultation` package)
- `notifications` (composes the shared `notifications` package)
- `authentication` (composes the shared `glauth` package)

## Running

```bash
melos run app:patient
# or
cd apps/patientapp && flutter run
```

Localization: `flutter gen-l10n` (configured via `l10n.yaml`).
