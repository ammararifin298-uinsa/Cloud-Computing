# =============================================================================
# LacakIn v2.6 - Dynamic Shard Expansion & Auto-Rebalance (2 -> 3..5 Shards)
# Contoh pakai: .\infra\db\sharding\expand-shards.ps1 -TargetShards 3
# =============================================================================
param(
  [ValidateRange(2, 5)]
  [int]$TargetShards = 3
)

$ErrorActionPreference = 'Stop'
$rootDir = Resolve-Path (Join-Path $PSScriptRoot '..\..\..')
Push-Location $rootDir

$pgUser = if ($env:POSTGRES_USER) { $env:POSTGRES_USER } else { "logistik" }
$pgPass = if ($env:POSTGRES_PASSWORD) { $env:POSTGRES_PASSWORD } else { "logistik_dr_pass" }
$envFile = Join-Path $rootDir '.env'
if (Test-Path $envFile) {
  foreach ($line in Get-Content $envFile) {
    if ($line -match '^\s*POSTGRES_USER=(.+)$') { $pgUser = $Matches[1].Trim() }
    if ($line -match '^\s*POSTGRES_PASSWORD=(.+)$') { $pgPass = $Matches[1].Trim() }
  }
}

try {
  if ($TargetShards -gt 2) {
    $extraSvcs = 3..$TargetShards | ForEach-Object { "db-shard-$_" }
    Write-Host "[1/3] Menyalakan shard dinamis: $($extraSvcs -join ', ') ..." -ForegroundColor Cyan
    docker compose -f docker-compose.yml -f docker-compose.shards-extra.yml up -d $extraSvcs
    Start-Sleep -Seconds 5
  }

  Write-Host "[2/3] Mendaftarkan Foreign Server & mempartisi ulang HASH(code) MODULUS $TargetShards ..." -ForegroundColor Yellow
  $sql = @("BEGIN;")
  for ($i = 1; $i -le $TargetShards; $i++) {
    $sql += @"
DO `$`$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_foreign_server WHERE srvname = 'shard_node_$i') THEN
    CREATE SERVER shard_node_$i FOREIGN DATA WRAPPER postgres_fdw OPTIONS (host 'db-shard-$i', port '5432', dbname 'logistik_shard', fetch_size '500');
  END IF;
END `$`$;
GRANT USAGE ON FOREIGN SERVER shard_node_$i TO PUBLIC;
CREATE USER MAPPING IF NOT EXISTS FOR PUBLIC SERVER shard_node_$i OPTIONS (user '$pgUser', password '$pgPass');
"@
  }

  $sql += "DROP TABLE IF EXISTS sharded_tracking_events CASCADE;"
  $sql += "DROP TABLE IF EXISTS sharded_shipments CASCADE;"
  $sql += @"
CREATE TABLE sharded_shipments (
  code TEXT NOT NULL, service_code TEXT NOT NULL, channel TEXT NOT NULL,
  current_status TEXT NOT NULL, payment_status TEXT NOT NULL,
  origin_city_id INTEGER, dest_city_id INTEGER, origin_hub_id INTEGER, dest_hub_id INTEGER,
  weight_kg NUMERIC(8,2), total_cost INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL, updated_at TIMESTAMPTZ NOT NULL
) PARTITION BY HASH (code);

CREATE TABLE sharded_tracking_events (
  id BIGINT NOT NULL, shipment_code TEXT NOT NULL, status TEXT NOT NULL,
  location TEXT, description TEXT, recorded_at TIMESTAMPTZ NOT NULL
) PARTITION BY HASH (shipment_code);
"@

  for ($i = 1; $i -le $TargetShards; $i++) {
    $rem = $i - 1
    $sql += "CREATE FOREIGN TABLE sharded_shipments_p$rem PARTITION OF sharded_shipments FOR VALUES WITH (MODULUS $TargetShards, REMAINDER $rem) SERVER shard_node_$i OPTIONS (schema_name 'public', table_name 'shipments_shard_data');"
    $sql += "CREATE FOREIGN TABLE sharded_tracking_events_p$rem PARTITION OF sharded_tracking_events FOR VALUES WITH (MODULUS $TargetShards, REMAINDER $rem) SERVER shard_node_$i OPTIONS (schema_name 'public', table_name 'tracking_events_shard_data');"
    $sql += "GRANT ALL ON sharded_shipments_p$rem, sharded_tracking_events_p$rem TO PUBLIC;"
  }

  $sql += "GRANT ALL ON sharded_shipments, sharded_tracking_events TO PUBLIC;"
  $sql += "DELETE FROM sharded_tracking_events; DELETE FROM sharded_shipments;"
  $sql += @"
INSERT INTO sharded_shipments
SELECT code, COALESCE(service_code,'REG'), COALESCE(channel,'ONLINE'), current_status, COALESCE(payment_status,'PAID'),
       origin_city_id, dest_city_id, origin_hub_id, dest_hub_id, weight_kg, COALESCE(total_cost,0),
       COALESCE(created_at, clock_timestamp()), COALESCE(updated_at, clock_timestamp())
FROM shipments WHERE deleted_at IS NULL;

INSERT INTO sharded_tracking_events
SELECT te.id, te.shipment_code, te.status, te.location, te.notes, COALESCE(te.recorded_at, clock_timestamp())
FROM tracking_events te JOIN shipments s ON s.code = te.shipment_code WHERE s.deleted_at IS NULL;
COMMIT;
"@

  $srvId = if ($env:SERVER_ID) { $env:SERVER_ID } else { "srv1" }
  ($sql -join "`n") | docker exec -i "lacakin-${srvId}-07-db-primary-1" psql -U logistik -d logistik

  Write-Host "[3/3] Distribusi data setelah rebalance ke $TargetShards shard:" -ForegroundColor Green
  for ($i = 1; $i -le $TargetShards; $i++) {
    $cName = "lacakin-${srvId}-07-db-shard-$i"
    docker exec $cName psql -U logistik -d logistik_shard -t -c "SELECT '${cName}: shipments=' || count(*) || ', events=' || (SELECT count(*) FROM tracking_events_shard_data) FROM shipments_shard_data;"
  }
} finally {
  Pop-Location
}
