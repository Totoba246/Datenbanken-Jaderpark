#!/usr/bin/env bash
# Führt DDL, INSERTs und alle Abfragen nacheinander gegen eine PostgreSQL-DB aus
# und bricht beim ersten Fehler ab.
#
# Nutzung:   ./sql/test.sh                  (Standard-DB "jaderpark")
#            DB=meine_db ./sql/test.sh
# Schnellste lokale DB:  docker run -d --name pg -e POSTGRES_PASSWORD=pw -p 5432:5432 postgres:16
#                        export PGHOST=localhost PGUSER=postgres PGPASSWORD=pw
set -euo pipefail
cd "$(dirname "$0")"
DB="${DB:-jaderpark}"

createdb "$DB" 2>/dev/null || true
PSQL=(psql -X -q -v ON_ERROR_STOP=1 -d "$DB")

echo "== DDL";      "${PSQL[@]}" -f 01_ddl.sql
echo "== INSERTs";  "${PSQL[@]}" -f 02_inserts.sql

echo "== Tupel pro Tabelle (Soll: 5)"
"${PSQL[@]}" -c "
  SELECT table_name AS tabelle,
         (xpath('/row/c/text()', query_to_xml(
            format('SELECT count(*) AS c FROM %I', table_name), false, true, '')))[1]::text::int AS tupel
  FROM information_schema.tables
  WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
  ORDER BY 1;" -P pager=off

for f in 03_abfragen/A*.sql; do
  echo "== $f"
  "${PSQL[@]}" -P pager=off -f "$f"
done
echo "Alles erfolgreich."
