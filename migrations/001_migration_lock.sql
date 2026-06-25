BEGIN;
SELECT pg_advisory_xact_lock(20260502);
CREATE TABLE IF NOT EXISTS migration_ledger (
  id text PRIMARY KEY,
  applied_at timestamptz NOT NULL DEFAULT now()
);
INSERT INTO migration_ledger (id)
VALUES ('001_migration_lock')
ON CONFLICT (id) DO NOTHING;
COMMIT;
