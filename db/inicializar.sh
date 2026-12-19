#!/bin/sh
set -eu
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<'SQL'
\getenv app_password APP_DB_PASSWORD
\getenv app_db POSTGRES_DB
CREATE ROLE anon NOLOGIN;
CREATE ROLE authenticated NOLOGIN;
CREATE ROLE cerrolargo LOGIN PASSWORD :'app_password';
ALTER DATABASE :"app_db" OWNER TO cerrolargo;
SQL
