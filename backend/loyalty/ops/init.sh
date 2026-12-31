#!/bin/sh
set -eu
# PostgreSQL reads the role password inside the container, never in argv.
psql -v ON_ERROR_STOP=1 --username postgres --dbname n42_loyalty_offchain <<'SQL'
DO $$
BEGIN
  EXECUTE format('CREATE ROLE points_app LOGIN PASSWORD %L', btrim(pg_read_file('/run/secrets/db_app'), E' \r\n'));
END $$;
GRANT USAGE, CREATE ON SCHEMA public TO points_app;
SQL
