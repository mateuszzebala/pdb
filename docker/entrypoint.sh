#!/bin/bash
set -u

DB=PBD
TMP_DB=PBD_import
SQLCMD=/opt/mssql-tools18/bin/sqlcmd
export SQLCMDPASSWORD="$MSSQL_SA_PASSWORD"

sql() { "$SQLCMD" -S localhost -U sa -C -b -I -f 65001 "$@"; }

/opt/mssql/bin/sqlservr &
PID=$!
trap 'kill -TERM "$PID"; wait "$PID"; exit 0' TERM INT

fail() {
    echo "[pbd] BŁĄD: $1"
    kill -TERM "$PID"
    wait "$PID"
    exit 1
}

echo "[pbd] Czekam na SQL Server..."
ready=0
for _ in $(seq 1 90); do
    if sql -l 2 -Q "SET NOCOUNT ON; SELECT 1" >/dev/null 2>&1; then ready=1; break; fi
    kill -0 "$PID" 2>/dev/null || { echo "[pbd] BŁĄD: SQL Server zakończył działanie"; exit 1; }
    sleep 2
done
[ "$ready" = 1 ] || fail "SQL Server nie wystartował na czas"

exists=$(sql -h -1 -W -Q "SET NOCOUNT ON; SELECT COUNT(*) FROM sys.databases WHERE name = N'$DB'" | tr -d '[:space:]')
if [ "$exists" = 0 ]; then
    echo "[pbd] Pierwszy start: tworzę bazę $DB"
    sql -Q "DROP DATABASE IF EXISTS [$TMP_DB]; CREATE DATABASE [$TMP_DB];" || fail "nie udało się utworzyć bazy"
    echo "[pbd] Import schema.sql"
    sql -d "$TMP_DB" -i /pbd/src/schema.sql || fail "import schema.sql"
    echo "[pbd] Import data.sql"
    sql -d "$TMP_DB" -i /pbd/src/data.sql || fail "import data.sql"
    sql -Q "ALTER DATABASE [$TMP_DB] MODIFY NAME = [$DB];" || fail "zmiana nazwy bazy"
    echo "[pbd] Gotowe: baza $DB zaimportowana"
elif [ "$exists" = 1 ]; then
    echo "[pbd] Baza $DB już istnieje, pomijam import"
else
    fail "nie udało się sprawdzić listy baz"
fi

echo "[pbd] Wczytuję views.sql"
if sql -d "$DB" -i /pbd/src/views.sql; then
    echo "[pbd] Widoki gotowe"
else
    echo "[pbd] BŁĄD: views.sql (baza działa dalej, popraw plik i uruchom ponownie)"
fi

wait "$PID"
