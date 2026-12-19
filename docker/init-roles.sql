DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'freecodecamp') THEN
    CREATE ROLE freecodecamp WITH LOGIN SUPERUSER;
  END IF;
END
$$;
