# Gluvia Clinical (`doctorapp`)

Doctor (clinician) application of the Gluvia platform.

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
- `patients` (app-specific, full Clean Architecture stack)
- `patient_workspace` (app-specific, full Clean Architecture stack)
- `cgm_review` (app-specific, full Clean Architecture stack)
- `diagnosis` (app-specific, full Clean Architecture stack)
- `consultations` (app-specific, full Clean Architecture stack)
- `follow_ups` (app-specific, full Clean Architecture stack)
- `settings` (app-specific, full Clean Architecture stack)
- `clinical_records` (composes the shared `clinical_records` package)
- `prescriptions` (composes the shared `prescriptions` package)
- `glucose_reports` (composes the shared `reports` package)
- `appointments` (composes the shared `appointments` package)
- `messaging` (composes the shared `messaging` package)
- `video_consultation` (composes the shared `video_consultation` package)
- `notifications` (composes the shared `notifications` package)
- `authentication` (composes the shared `glauth` package)

## Running

```bash
melos run app:doctor
# or
cd apps/doctorapp && flutter run
```

Localization: `flutter gen-l10n` (configured via `l10n.yaml`).
