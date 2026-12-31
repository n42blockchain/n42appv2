#!/bin/sh
set -eu
# PostgreSQL reads the role password inside the container, never in argv.
psql -v ON_ERROR_STOP=1 --username postgres --dbname n42_swap_eth <<'SQL'
DO $$
BEGIN
  EXECUTE format('CREATE ROLE swap_app LOGIN PASSWORD %L', btrim(pg_read_file('/run/secrets/db_app'), E' \r\n'));
END $$;
GRANT USAGE, CREATE ON SCHEMA public TO swap_app;
SQL
