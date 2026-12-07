#!/bin/sh
# =============================================================================
# Entrypoint PostgreSQL Replica untuk Server 2 (Laptop Cadangan — RPO = 0)
# Menarik pg_basebackup dari Server 1 (UPSTREAM_HOST:UPSTREAM_PORT) lalu streaming WAL sinkron
# =============================================================================
set -eu

UPSTREAM_HOST="${UPSTREAM_HOST:?UPSTREAM_HOST wajib diisi}"
UPSTREAM_PORT="${UPSTREAM_PORT:-5432}"
REPL_USER="${REPL_USER:-logistik}"
export PGPASSWORD="${POSTGRES_PASSWORD:-logistik_dr_pass}"
APP_NAME="${APP_NAME:-laptop2_standby}"

if [ ! -s "$PGDATA/PG_VERSION" ]; then
  echo "[standby-s2] Menunggu Server 1 ($UPSTREAM_HOST:$UPSTREAM_PORT)..."
  until pg_isready -h "$UPSTREAM_HOST" -p "$UPSTREAM_PORT" -U "$REPL_USER" >/dev/null 2>&1; do
    sleep 2
  done

  echo "[standby-s2] Menyalin basis data awal via pg_basebackup dari $UPSTREAM_HOST:$UPSTREAM_PORT..."
  rm -rf "${PGDATA:?}"/*
  pg_basebackup -h "$UPSTREAM_HOST" -p "$UPSTREAM_PORT" -U "$REPL_USER" -D "$PGDATA" -Fp -Xs -P -R

  # Set application_name unik agar terdaftar di synchronous_standby_names Server 1 (RPO = 0)
  sed -i "s|primary_conninfo = '|primary_conninfo = 'application_name=${APP_NAME} |" "$PGDATA/postgresql.auto.conf" || true
  chown -R postgres:postgres "$PGDATA"
  chmod 0700 "$PGDATA"
fi

exec docker-entrypoint.sh postgres -c hot_standby=on -c max_connections=150
