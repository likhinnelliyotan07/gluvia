# Database Overview (placeholder)

The backend is Supabase (Postgres). The schema is intentionally not
implemented yet; this document describes the intended domains:

- `profiles` — one row per user (role, contact) linked to `auth.users`.
- `patients` / `doctors` / `coaches` — role profile data.
- `care_team_assignments` — patient ↔ doctor/coach relations.
- `cgm_devices`, `glucose_readings` — device registry and time-series
  readings.
- `appointments`, `consultations` — scheduling and video sessions.
- `clinical_records`, `diagnoses`, `prescriptions` — clinical data.
- `health_plans`, `meal_plans`, `workout_plans`, `food_diary`,
  `activity_logs` — coaching and self-management data.
- `messages`, `notifications` — communication.
- `audit_log` — administrative actions.

## Non-negotiables

- Row Level Security on every table; authorization is enforced by the
  database and edge functions, never only by the UI.
- Migrations live in `supabase/migrations` and are reviewed like code.
- No PHI in logs; secrets only in environment configuration.
