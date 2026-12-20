-- Patient onboarding: extended patient profile, allergies, medical
-- conditions and diet preferences, all with Row Level Security.

-- Extended patient profile columns.
ALTER TABLE public.patients
  ADD COLUMN IF NOT EXISTS gender text CHECK (
    gender IN ('male', 'female', 'other', 'prefer_not_to_say')
  ),
  ADD COLUMN IF NOT EXISTS phone text,
  ADD COLUMN IF NOT EXISTS emergency_contact_name text,
  ADD COLUMN IF NOT EXISTS emergency_contact_phone text,
  ADD COLUMN IF NOT EXISTS height_cm numeric CHECK (
    height_cm > 0 AND height_cm < 300
  ),
  ADD COLUMN IF NOT EXISTS weight_kg numeric CHECK (
    weight_kg > 0 AND weight_kg < 500
  ),
  ADD COLUMN IF NOT EXISTS blood_group text,
  ADD COLUMN IF NOT EXISTS onboarding_completed_at timestamptz;

-- Allergies recorded during onboarding.
CREATE TABLE IF NOT EXISTS public.allergies (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id uuid NOT NULL REFERENCES public.patients (id) ON DELETE CASCADE,
  allergen text NOT NULL,
  severity text NOT NULL DEFAULT 'mild' CHECK (
    severity IN ('none', 'mild', 'moderate', 'severe')
  ),
  notes text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- Medical conditions recorded during onboarding.
CREATE TABLE IF NOT EXISTS public.medical_conditions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id uuid NOT NULL REFERENCES public.patients (id) ON DELETE CASCADE,
  condition_name text NOT NULL,
  status text NOT NULL DEFAULT 'active' CHECK (
    status IN ('active', 'managed', 'resolved')
  ),
  diagnosed_date date,
  notes text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- Diet preferences recorded during onboarding.
CREATE TABLE IF NOT EXISTS public.diet_preferences (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id uuid NOT NULL REFERENCES public.patients (id) ON DELETE CASCADE,
  diet_type text NOT NULL CHECK (
    diet_type IN (
      'vegetarian',
      'non_vegetarian',
      'vegan',
      'eggetarian',
      'jain',
      'keto',
      'other'
    )
  ),
  notes text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- Generic updated_at maintenance.
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at := now();
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS set_patients_updated_at ON public.patients;
CREATE TRIGGER set_patients_updated_at
  BEFORE UPDATE ON public.patients
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

DROP TRIGGER IF EXISTS set_allergies_updated_at ON public.allergies;
CREATE TRIGGER set_allergies_updated_at
  BEFORE UPDATE ON public.allergies
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

DROP TRIGGER IF EXISTS set_medical_conditions_updated_at
  ON public.medical_conditions;
CREATE TRIGGER set_medical_conditions_updated_at
  BEFORE UPDATE ON public.medical_conditions
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

DROP TRIGGER IF EXISTS set_diet_preferences_updated_at
  ON public.diet_preferences;
CREATE TRIGGER set_diet_preferences_updated_at
  BEFORE UPDATE ON public.diet_preferences
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- Lookup indexes for patient-owned rows.
CREATE INDEX IF NOT EXISTS allergies_patient_id_idx
  ON public.allergies (patient_id);
CREATE INDEX IF NOT EXISTS medical_conditions_patient_id_idx
  ON public.medical_conditions (patient_id);
CREATE INDEX IF NOT EXISTS diet_preferences_patient_id_idx
  ON public.diet_preferences (patient_id);

-- Row Level Security: patients manage their own onboarding data.
ALTER TABLE public.allergies ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.medical_conditions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.diet_preferences ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Patients can view own allergies"
  ON public.allergies FOR SELECT
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can insert own allergies"
  ON public.allergies FOR INSERT
  WITH CHECK (auth.uid() = patient_id);

CREATE POLICY "Patients can update own allergies"
  ON public.allergies FOR UPDATE
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can delete own allergies"
  ON public.allergies FOR DELETE
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can view own medical conditions"
  ON public.medical_conditions FOR SELECT
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can insert own medical conditions"
  ON public.medical_conditions FOR INSERT
  WITH CHECK (auth.uid() = patient_id);

CREATE POLICY "Patients can update own medical conditions"
  ON public.medical_conditions FOR UPDATE
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can delete own medical conditions"
  ON public.medical_conditions FOR DELETE
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can view own diet preferences"
  ON public.diet_preferences FOR SELECT
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can insert own diet preferences"
  ON public.diet_preferences FOR INSERT
  WITH CHECK (auth.uid() = patient_id);

CREATE POLICY "Patients can update own diet preferences"
  ON public.diet_preferences FOR UPDATE
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can delete own diet preferences"
  ON public.diet_preferences FOR DELETE
  USING (auth.uid() = patient_id);
