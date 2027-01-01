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
