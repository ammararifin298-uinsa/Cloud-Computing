-- =============================================================================
-- LacakIn v2.5 - Skema Fisik Worker Shard (dijalankan otomatis di db-shard-1 & db-shard-2)
-- Menyimpan potongan horizontal (shard) tabel shipments & tracking_events
-- =============================================================================

CREATE TABLE IF NOT EXISTS shipments_shard_data (
    code              TEXT PRIMARY KEY,
    service_code      TEXT NOT NULL,
    channel           TEXT NOT NULL,
    current_status    TEXT NOT NULL,
    payment_status    TEXT NOT NULL,
    origin_city_id    INTEGER,
    dest_city_id      INTEGER,
    origin_hub_id     INTEGER,
    dest_hub_id       INTEGER,
    weight_kg         NUMERIC(8,2),
    total_cost        INTEGER NOT NULL DEFAULT 0,
    created_at        TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    updated_at        TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp()
);

CREATE INDEX IF NOT EXISTS idx_shard_shipments_status ON shipments_shard_data (current_status);
CREATE INDEX IF NOT EXISTS idx_shard_shipments_cities ON shipments_shard_data (origin_city_id, dest_city_id);

CREATE TABLE IF NOT EXISTS tracking_events_shard_data (
    id                BIGINT NOT NULL,
    shipment_code     TEXT NOT NULL,
    status            TEXT NOT NULL,
    location          TEXT,
    description       TEXT,
    recorded_at       TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    PRIMARY KEY (shipment_code, id)
);

CREATE INDEX IF NOT EXISTS idx_shard_events_code ON tracking_events_shard_data (shipment_code, recorded_at DESC);
