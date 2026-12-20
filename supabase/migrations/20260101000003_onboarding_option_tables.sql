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
