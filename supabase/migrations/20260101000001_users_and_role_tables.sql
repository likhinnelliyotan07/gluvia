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
