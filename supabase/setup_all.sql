-- User role enum, core users table, role-specific tables, RLS, and automatic
-- provisioning trigger on auth.users insert.

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'user_role') THEN
    CREATE TYPE public.user_role AS ENUM (
      'patient',
      'doctor',
      'super_admin',
      'health_coach',
      'diet_coach',
      'fitness_coach'
    );
  END IF;
END
$$;

-- Core users table
CREATE TABLE IF NOT EXISTS public.users (
  id uuid PRIMARY KEY REFERENCES auth.users (id) ON DELETE CASCADE,
  email text NOT NULL UNIQUE,
  full_name text,
  role public.user_role NOT NULL DEFAULT 'patient',
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- Patient profile table
CREATE TABLE IF NOT EXISTS public.patients (
  id uuid PRIMARY KEY REFERENCES public.users (id) ON DELETE CASCADE,
  date_of_birth date,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- Doctor profile table
CREATE TABLE IF NOT EXISTS public.doctors (
  id uuid PRIMARY KEY REFERENCES public.users (id) ON DELETE CASCADE,
  specialization text,
  license_number text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- Admin profile table
CREATE TABLE IF NOT EXISTS public.admins (
  id uuid PRIMARY KEY REFERENCES public.users (id) ON DELETE CASCADE,
  access_level text NOT NULL DEFAULT 'super_admin',
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- Coach profile table (health_coach, diet_coach, fitness_coach)
CREATE TABLE IF NOT EXISTS public.coaches (
  id uuid PRIMARY KEY REFERENCES public.users (id) ON DELETE CASCADE,
  coach_type public.user_role NOT NULL CHECK (
    coach_type IN ('health_coach', 'diet_coach', 'fitness_coach')
  ),
  specialization text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- Enable Row Level Security on every table
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.patients ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.doctors ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.admins ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.coaches ENABLE ROW LEVEL SECURITY;

-- Self-access RLS policies
CREATE POLICY "Users can view own record"
  ON public.users FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Users can update own record"
  ON public.users FOR UPDATE
  USING (auth.uid() = id);

CREATE POLICY "Patients can view own record"
  ON public.patients FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Patients can update own record"
  ON public.patients FOR UPDATE
  USING (auth.uid() = id);

CREATE POLICY "Doctors can view own record"
  ON public.doctors FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Doctors can update own record"
  ON public.doctors FOR UPDATE
  USING (auth.uid() = id);

CREATE POLICY "Admins can view own record"
  ON public.admins FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Coaches can view own record"
  ON public.coaches FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Coaches can update own record"
  ON public.coaches FOR UPDATE
  USING (auth.uid() = id);

-- Automatic provisioning trigger on auth.users creation
CREATE OR REPLACE FUNCTION public.handle_new_auth_user()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_raw_role text;
  v_role public.user_role;
  v_full_name text;
BEGIN
  v_raw_role := NULLIF(BTRIM(COALESCE(NEW.raw_user_meta_data->>'role', '')), '');
  v_full_name := NULLIF(
    BTRIM(
      COALESCE(
        NEW.raw_user_meta_data->>'display_name',
        NEW.raw_user_meta_data->>'full_name',
        ''
      )
    ),
    ''
  );

  BEGIN
    v_role := COALESCE(v_raw_role, 'patient')::public.user_role;
  EXCEPTION
    WHEN invalid_text_representation THEN
      v_role := 'patient';
  END;

  INSERT INTO public.users (id, email, full_name, role)
  VALUES (NEW.id, COALESCE(NEW.email, ''), v_full_name, v_role)
  ON CONFLICT (id) DO UPDATE
    SET email = EXCLUDED.email,
        full_name = COALESCE(EXCLUDED.full_name, public.users.full_name),
        role = EXCLUDED.role,
        updated_at = now();

  IF v_role = 'patient' THEN
    INSERT INTO public.patients (id)
    VALUES (NEW.id)
    ON CONFLICT (id) DO NOTHING;
  ELSIF v_role = 'doctor' THEN
    INSERT INTO public.doctors (id)
    VALUES (NEW.id)
    ON CONFLICT (id) DO NOTHING;
  ELSIF v_role = 'super_admin' THEN
    INSERT INTO public.admins (id)
    VALUES (NEW.id)
    ON CONFLICT (id) DO NOTHING;
  ELSIF v_role IN ('health_coach', 'diet_coach', 'fitness_coach') THEN
    INSERT INTO public.coaches (id, coach_type)
    VALUES (NEW.id, v_role)
    ON CONFLICT (id) DO NOTHING;
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_auth_user();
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
-- Onboarding option catalogs: allergens, medical conditions and diet
-- types (including diet icons) loaded from the database instead of being
-- hardcoded in the app.

-- Selectable allergens.
CREATE TABLE IF NOT EXISTS public.allergy_options (
  key text PRIMARY KEY,
  display_name text NOT NULL,
  display_order int NOT NULL DEFAULT 0,
  is_active bool NOT NULL DEFAULT true
);

-- Selectable medical conditions.
CREATE TABLE IF NOT EXISTS public.condition_options (
  key text PRIMARY KEY,
  display_name text NOT NULL,
  category text,
  display_order int NOT NULL DEFAULT 0,
  is_active bool NOT NULL DEFAULT true
);

-- Selectable diet types; `icon` is a stable icon name mapped to a
-- Material icon in the presentation layer.
CREATE TABLE IF NOT EXISTS public.diet_type_options (
  key text PRIMARY KEY,
  display_name text NOT NULL,
  description text,
  icon text NOT NULL,
  display_order int NOT NULL DEFAULT 0,
  is_active bool NOT NULL DEFAULT true
);

-- Diet preferences now reference the option catalog instead of a
-- hardcoded value list.
ALTER TABLE public.diet_preferences
  DROP CONSTRAINT IF EXISTS diet_preferences_diet_type_check;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'diet_preferences_diet_type_fkey'
  ) THEN
    ALTER TABLE public.diet_preferences
      ADD CONSTRAINT diet_preferences_diet_type_fkey
      FOREIGN KEY (diet_type) REFERENCES public.diet_type_options (key);
  END IF;
END
$$;

-- Reference data is world-readable by authenticated users.
ALTER TABLE public.allergy_options ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.condition_options ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.diet_type_options ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view allergy options"
  ON public.allergy_options FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Authenticated users can view condition options"
  ON public.condition_options FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Authenticated users can view diet type options"
  ON public.diet_type_options FOR SELECT
  TO authenticated
  USING (true);

-- Catalog seeds (idempotent).
INSERT INTO public.allergy_options (key, display_name, display_order) VALUES
  ('peanuts', 'Peanuts', 1),
  ('tree_nuts', 'Tree nuts', 2),
  ('milk', 'Milk', 3),
  ('eggs', 'Eggs', 4),
  ('fish', 'Fish', 5),
  ('shellfish', 'Shellfish', 6),
  ('soy', 'Soy', 7),
  ('wheat', 'Wheat (Gluten)', 8),
  ('sesame', 'Sesame', 9),
  ('penicillin', 'Penicillin', 10),
  ('latex', 'Latex', 11),
  ('dust_mites', 'Dust mites', 12),
  ('pollen', 'Pollen', 13),
  ('pet_dander', 'Pet dander', 14),
  ('insect_stings', 'Insect stings', 15)
ON CONFLICT (key) DO NOTHING;

INSERT INTO public.condition_options
  (key, display_name, category, display_order) VALUES
  ('type_1_diabetes', 'Type 1 diabetes', 'endocrine', 1),
  ('type_2_diabetes', 'Type 2 diabetes', 'endocrine', 2),
  ('hypertension', 'Hypertension', 'cardiovascular', 3),
  ('heart_disease', 'Heart disease', 'cardiovascular', 4),
  ('asthma', 'Asthma', 'respiratory', 5),
  ('copd', 'COPD', 'respiratory', 6),
  ('hypothyroidism', 'Hypothyroidism', 'endocrine', 7),
  ('hyperthyroidism', 'Hyperthyroidism', 'endocrine', 8),
  ('pcos', 'PCOS', 'endocrine', 9),
  ('chronic_kidney_disease', 'Chronic kidney disease', 'renal', 10),
  ('obesity', 'Obesity', 'metabolic', 11),
  ('anemia', 'Anemia', 'hematologic', 12),
  ('migraine', 'Migraine', 'neurologic', 13),
  ('epilepsy', 'Epilepsy', 'neurologic', 14),
  ('depression', 'Depression', 'mental_health', 15),
  ('anxiety', 'Anxiety', 'mental_health', 16)
ON CONFLICT (key) DO NOTHING;

INSERT INTO public.diet_type_options
  (key, display_name, description, icon, display_order) VALUES
  ('vegetarian', 'Vegetarian', 'No meat or fish', 'leaf', 1),
  ('non_vegetarian', 'Non-vegetarian', 'Meat and fish included', 'meat', 2),
  ('vegan', 'Vegan', 'No animal products', 'sprout', 3),
  ('eggetarian', 'Eggetarian', 'Vegetarian plus eggs', 'egg', 4),
  ('jain', 'Jain', 'Vegetarian without root vegetables', 'lotus', 5),
  ('keto', 'Ketogenic', 'Low carb, high fat', 'flame', 6),
  ('other', 'Other', 'Something else', 'more', 7)
ON CONFLICT (key) DO NOTHING;
-- Additional patient onboarding columns for the 3-step onboarding flow
-- (Step 1: age, avatar_url; Step 2: medical_notes; Step 3: relationship, notes)
-- and primary condition catalog entries matching the onboarding UI.

ALTER TABLE public.patients
  ADD COLUMN IF NOT EXISTS age integer CHECK (age > 0 AND age < 150),
  ADD COLUMN IF NOT EXISTS avatar_url text,
  ADD COLUMN IF NOT EXISTS medical_notes text,
  ADD COLUMN IF NOT EXISTS emergency_contact_relationship text,
  ADD COLUMN IF NOT EXISTS emergency_contact_notes text;

INSERT INTO public.condition_options
  (key, display_name, category, display_order) VALUES
  ('diabetes', 'Diabetes', 'endocrine', 0),
  ('thyroid', 'Thyroid', 'endocrine', 6),
  ('others', 'Others', 'other', 99)
ON CONFLICT (key) DO NOTHING;
-- Public avatars bucket + RLS policies so authenticated users can upload
-- and update their own profile photo at `<user_id>/<filename>`.

INSERT INTO storage.buckets (id, name, public)
VALUES ('avatars', 'avatars', true)
ON CONFLICT (id) DO NOTHING;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'storage'
      AND tablename = 'objects'
      AND policyname = 'Avatar images are publicly accessible'
  ) THEN
    CREATE POLICY "Avatar images are publicly accessible"
      ON storage.objects FOR SELECT
      USING (bucket_id = 'avatars');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'storage'
      AND tablename = 'objects'
      AND policyname = 'Users can upload own avatar'
  ) THEN
    CREATE POLICY "Users can upload own avatar"
      ON storage.objects FOR INSERT
      TO authenticated
      WITH CHECK (
        bucket_id = 'avatars'
        AND auth.uid()::text = (storage.foldername(name))[1]
      );
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'storage'
      AND tablename = 'objects'
      AND policyname = 'Users can update own avatar'
  ) THEN
    CREATE POLICY "Users can update own avatar"
      ON storage.objects FOR UPDATE
      TO authenticated
      USING (
        bucket_id = 'avatars'
        AND auth.uid()::text = (storage.foldername(name))[1]
      );
  END IF;
END
$$;
-- Patient home screen targets, foods catalog (seeded for testing),
-- diet_logs, and glucose_readings with Row Level Security.

ALTER TABLE public.patients
  ADD COLUMN IF NOT EXISTS target_weight_kg numeric CHECK (
    target_weight_kg > 0 AND target_weight_kg < 500
  ),
  ADD COLUMN IF NOT EXISTS activity_level text NOT NULL DEFAULT 'moderate' CHECK (
    activity_level IN ('sedentary', 'light', 'moderate', 'active')
  ),
  ADD COLUMN IF NOT EXISTS target_glucose_min integer NOT NULL DEFAULT 70,
  ADD COLUMN IF NOT EXISTS target_glucose_max integer NOT NULL DEFAULT 140;

-- Food catalog (readable by all authenticated users).
CREATE TABLE IF NOT EXISTS public.foods (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL UNIQUE,
  category text NOT NULL DEFAULT 'general',
  serving_label text NOT NULL DEFAULT '1 serving',
  calories numeric NOT NULL CHECK (calories >= 0),
  carbs_g numeric NOT NULL DEFAULT 0 CHECK (carbs_g >= 0),
  protein_g numeric NOT NULL DEFAULT 0 CHECK (protein_g >= 0),
  fat_g numeric NOT NULL DEFAULT 0 CHECK (fat_g >= 0),
  glycemic_index integer,
  is_active bool NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- Patient daily diet tracking logs.
CREATE TABLE IF NOT EXISTS public.diet_logs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id uuid NOT NULL REFERENCES public.patients (id) ON DELETE CASCADE,
  food_id uuid REFERENCES public.foods (id) ON DELETE SET NULL,
  food_name text NOT NULL,
  meal_type text NOT NULL CHECK (
    meal_type IN ('breakfast', 'lunch', 'dinner', 'snack')
  ),
  servings numeric NOT NULL DEFAULT 1 CHECK (servings > 0),
  calories numeric NOT NULL CHECK (calories >= 0),
  carbs_g numeric NOT NULL DEFAULT 0 CHECK (carbs_g >= 0),
  protein_g numeric NOT NULL DEFAULT 0 CHECK (protein_g >= 0),
  fat_g numeric NOT NULL DEFAULT 0 CHECK (fat_g >= 0),
  logged_at timestamptz NOT NULL DEFAULT now(),
  created_at timestamptz NOT NULL DEFAULT now()
);

-- Patient blood glucose readings.
CREATE TABLE IF NOT EXISTS public.glucose_readings (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id uuid NOT NULL REFERENCES public.patients (id) ON DELETE CASCADE,
  value_mg_dl numeric NOT NULL CHECK (value_mg_dl > 0 AND value_mg_dl < 1000),
  reading_type text NOT NULL DEFAULT 'random' CHECK (
    reading_type IN ('fasting', 'post_meal', 'random')
  ),
  recorded_at timestamptz NOT NULL DEFAULT now(),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS diet_logs_patient_logged_idx
  ON public.diet_logs (patient_id, logged_at DESC);

CREATE INDEX IF NOT EXISTS glucose_readings_patient_recorded_idx
  ON public.glucose_readings (patient_id, recorded_at DESC);

-- RLS
ALTER TABLE public.foods ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.diet_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.glucose_readings ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can view foods"
  ON public.foods FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Patients can view own diet logs"
  ON public.diet_logs FOR SELECT
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can insert own diet logs"
  ON public.diet_logs FOR INSERT
  WITH CHECK (auth.uid() = patient_id);

CREATE POLICY "Patients can delete own diet logs"
  ON public.diet_logs FOR DELETE
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can view own glucose readings"
  ON public.glucose_readings FOR SELECT
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can insert own glucose readings"
  ON public.glucose_readings FOR INSERT
  WITH CHECK (auth.uid() = patient_id);

-- Seed test foods (diabetes-friendly & everyday meals, idempotent).
INSERT INTO public.foods
  (name, category, serving_label, calories, carbs_g, protein_g, fat_g, glycemic_index) VALUES
  ('Oatmeal (Plain)', 'breakfast', '1 bowl (200g)', 150, 27, 5, 3, 55),
  ('Idli with Sambar', 'breakfast', '2 pcs + 1 cup', 210, 38, 8, 3, 58),
  ('Boiled Egg', 'protein', '1 large egg', 78, 0.6, 6.3, 5.3, 0),
  ('Grilled Chicken Breast', 'protein', '150g', 248, 0, 46, 5.4, 0),
  ('Whole Wheat Roti', 'grain', '1 medium roti', 104, 20, 3.5, 1.2, 52),
  ('Brown Rice (Cooked)', 'grain', '1 cup (195g)', 216, 45, 5, 1.8, 50),
  ('Moong Dal (Lentil Curry)', 'protein', '1 bowl (200g)', 180, 26, 12, 3, 42),
  ('Mixed Vegetable Salad', 'vegetable', '1 bowl (150g)', 65, 11, 2.5, 1.5, 25),
  ('Greek Yogurt (Unsweetened)', 'dairy', '1 cup (170g)', 100, 6, 17, 0.7, 11),
  ('Apple (Medium)', 'fruit', '1 medium (182g)', 95, 25, 0.5, 0.3, 36),
  ('Almonds (Raw)', 'snack', '15g (about 12)', 87, 3.2, 3.2, 7.5, 15),
  ('Grilled Salmon', 'protein', '150g', 310, 0, 34, 18, 0)
ON CONFLICT (name) DO NOTHING;
-- Food preparation methods and patient daily metrics tracking
-- (weight, water, activity).

-- How a food is prepared, shown with diet suggestions.
ALTER TABLE public.foods
  ADD COLUMN IF NOT EXISTS preparation_method text;

-- Preparation methods for the seeded catalog.
UPDATE public.foods SET preparation_method =
  'Cook 1 cup rolled oats in 2 cups water for 5 minutes on medium heat. Top with cinnamon and fresh fruit.'
  WHERE name = 'Oatmeal (Plain)' AND preparation_method IS NULL;
UPDATE public.foods SET preparation_method =
  'Steam idlis for 10 minutes. Warm sambar, garnish with coriander, and serve with coconut chutney.'
  WHERE name = 'Idli with Sambar' AND preparation_method IS NULL;
UPDATE public.foods SET preparation_method =
  'Boil for 8-10 minutes. Peel and slice; season with a pinch of salt and pepper.'
  WHERE name = 'Boiled Egg' AND preparation_method IS NULL;
UPDATE public.foods SET preparation_method =
  'Marinate with lemon, garlic and herbs for 15 minutes. Grill 6-7 minutes per side on medium-high heat.'
  WHERE name = 'Grilled Chicken Breast' AND preparation_method IS NULL;
UPDATE public.foods SET preparation_method =
  'Knead whole wheat flour into a soft dough. Roll thin and cook 30-40 seconds per side on a hot tawa.'
  WHERE name = 'Whole Wheat Roti' AND preparation_method IS NULL;
UPDATE public.foods SET preparation_method =
  'Rinse and drain rice. Simmer in 2.5 cups water for 20 minutes on low heat, covered, until tender.'
  WHERE name = 'Brown Rice (Cooked)' AND preparation_method IS NULL;
UPDATE public.foods SET preparation_method =
  'Pressure cook moong dal with turmeric and salt for 3 whistles. Temper with cumin, curry leaves and ghee.'
  WHERE name = 'Moong Dal (Lentil Curry)' AND preparation_method IS NULL;

-- One value per patient, date and metric type.
CREATE TABLE IF NOT EXISTS public.patient_daily_metrics (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id uuid NOT NULL REFERENCES public.patients (id) ON DELETE CASCADE,
  metric_date date NOT NULL DEFAULT CURRENT_DATE,
  metric_type text NOT NULL CHECK (
    metric_type IN ('weight_kg', 'water_ml', 'activity_minutes', 'steps')
  ),
  value numeric NOT NULL CHECK (value >= 0),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (patient_id, metric_date, metric_type)
);

DROP TRIGGER IF EXISTS set_patient_daily_metrics_updated_at
  ON public.patient_daily_metrics;
CREATE TRIGGER set_patient_daily_metrics_updated_at
  BEFORE UPDATE ON public.patient_daily_metrics
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE INDEX IF NOT EXISTS patient_daily_metrics_patient_date_idx
  ON public.patient_daily_metrics (patient_id, metric_date DESC);

ALTER TABLE public.patient_daily_metrics ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Patients can view own daily metrics"
  ON public.patient_daily_metrics FOR SELECT
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can insert own daily metrics"
  ON public.patient_daily_metrics FOR INSERT
  WITH CHECK (auth.uid() = patient_id);

CREATE POLICY "Patients can update own daily metrics"
  ON public.patient_daily_metrics FOR UPDATE
  USING (auth.uid() = patient_id);

CREATE POLICY "Patients can delete own daily metrics"
  ON public.patient_daily_metrics FOR DELETE
  USING (auth.uid() = patient_id);
