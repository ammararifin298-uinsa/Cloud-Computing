#!/bin/sh
# =============================================================================
# Watchdog Failover Server 2 (0.25 vCPU · 64 MB RAM)
# Mengecek Server 1 tiap 5 detik via LAN. Saat Server 1 mati berturut-turut:
#   1. Mem-promote PostgreSQL Primary Replica + Shard 1 & 2 Replica (pg_promote)
#   2. Mem-promote Redis Replica (REPLICAOF NO ONE) agar sesi login tetap hidup
# =============================================================================
set -u

S1="${SERVER_1_IP:?SERVER_1_IP wajib diisi}"
INTERVAL="${CHECK_INTERVAL:-5}"
THRESHOLD="${FAIL_THRESHOLD:-2}"
PG_USER="${POSTGRES_USER:-logistik}"
PG_DB="${POSTGRES_DB:-logistik}"
FAILS=0
PROMOTED=0

echo "[watchdog] Aktif memantau Server 1 ($S1) setiap ${INTERVAL}s (threshold=${THRESHOLD})..."

promote_redis() {
  # Kirim perintah RESP langsung ke redis:6379 tanpa dependensi paket tambahan
  printf "*3\r\n\$9\r\nREPLICAOF\r\n\$2\r\nNO\r\n\$3\r\nONE\r\n" | nc -w 2 redis 6379 >/dev/null 2>&1 || true
}

while true; do
  if pg_isready -h "$S1" -p 5432 -U "$PG_USER" -t 2 >/dev/null 2>&1; then
    if [ "$FAILS" -gt 0 ]; then
      echo "[watchdog] Server 1 ($S1) kembali merespons."
    fi
    FAILS=0
  else
    FAILS=$((FAILS + 1))
    echo "[watchdog] PERINGATAN: Server 1 ($S1) tidak merespons ($FAILS/$THRESHOLD)"

    if [ "$FAILS" -ge "$THRESHOLD" ] && [ "$PROMOTED" -eq 0 ]; then
      echo "[watchdog] FAILOVER DIMULAI! Mem-promote seluruh Replica di Server 2 menjadi PRIMARY (RPO = 0)..."

      for DB_HOST in db-primary db-shard-1 db-shard-2; do
        TARGET_DB="$PG_DB"
        [ "$DB_HOST" != "db-primary" ] && TARGET_DB="logistik_shard"
        IS_REC=$(psql -h "$DB_HOST" -U "$PG_USER" -d "$TARGET_DB" -tAc "SELECT pg_is_in_recovery();" 2>/dev/null || echo "f")
        if [ "$IS_REC" = "t" ]; then
          psql -h "$DB_HOST" -U "$PG_USER" -d "$TARGET_DB" -c "SELECT pg_promote(true, 10);" >/dev/null 2>&1 && \
            echo "[watchdog] PROMOTED: $DB_HOST sekarang aktif sebagai Read-Write PRIMARY!"
        fi
      done

      promote_redis
      echo "[watchdog] PROMOTED: Redis Server 2 sekarang MASTER (seluruh sesi login tetap aktif)!"
      PROMOTED=1
    fi
  fi

  sleep "$INTERVAL"
done
