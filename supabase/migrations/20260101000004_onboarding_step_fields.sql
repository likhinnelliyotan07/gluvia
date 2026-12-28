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
