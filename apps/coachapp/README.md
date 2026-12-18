# Gluvia Care (`coachapp`)

Coach + Super Admin application of the Gluvia platform, covering Health, Diet and Fitness Coach roles.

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
- `admin/user_management` (app-specific, full Clean Architecture stack)
- `admin/doctor_management` (app-specific, full Clean Architecture stack)
- `admin/coach_management` (app-specific, full Clean Architecture stack)
- `admin/assignments` (app-specific, full Clean Architecture stack)
- `admin/device_integrations` (app-specific, full Clean Architecture stack)
- `admin/reports` (app-specific, full Clean Architecture stack)
- `admin/audit` (app-specific, full Clean Architecture stack)
- `health_coach/assessments` (app-specific, full Clean Architecture stack)
- `health_coach/health_goals` (app-specific, full Clean Architecture stack)
- `health_coach/care_plans` (app-specific, full Clean Architecture stack)
- `diet_coach/food_catalogue` (app-specific, full Clean Architecture stack)
- `diet_coach/nutrition` (app-specific, full Clean Architecture stack)
- `diet_coach/food_diary` (app-specific, full Clean Architecture stack)
- `fitness_coach/exercise_library` (app-specific, full Clean Architecture stack)
- `fitness_coach/activity_tracking` (app-specific, full Clean Architecture stack)
- `settings` (app-specific, full Clean Architecture stack)
- `admin/patient_management` (composes the shared `patient_management` package)
- `health_coach/patients` (composes the shared `patient_management` package)
- `diet_coach/patients` (composes the shared `patient_management` package)
- `diet_coach/meal_plans` (composes the shared `meal_plans` package)
- `fitness_coach/patients` (composes the shared `patient_management` package)
- `fitness_coach/workout_plans` (composes the shared `workout_plans` package)
- `appointments` (composes the shared `appointments` package)
- `messaging` (composes the shared `messaging` package)
- `video_consultation` (composes the shared `video_consultation` package)
- `notifications` (composes the shared `notifications` package)
- `authentication` (composes the shared `glauth` package)

## Running

```bash
melos run app:coach
# or
cd apps/coachapp && flutter run
```

Localization: `flutter gen-l10n` (configured via `l10n.yaml`).
