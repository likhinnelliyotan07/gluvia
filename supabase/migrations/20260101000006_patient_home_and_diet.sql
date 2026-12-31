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
