-- =============================================================================
-- LacakIn v2.5 - Sharding Database Otomatis (PostgreSQL 16 Declarative HASH + postgres_fdw)
-- Memecah data shipments & tracking_events secara otomatis berdasarkan hash(code)
-- ke dua kontainer fisik terpisah: lacakin-db-shard-1 (p0) & lacakin-db-shard-2 (p1)
-- =============================================================================

BEGIN;

CREATE EXTENSION IF NOT EXISTS postgres_fdw;

-- 1. Registrasi Foreign Server ke masing-masing node shard fisik
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_foreign_server WHERE srvname = 'shard_node_1') THEN
        CREATE SERVER shard_node_1
            FOREIGN DATA WRAPPER postgres_fdw
            OPTIONS (host 'db-shard-1', port '5432', dbname 'logistik_shard', fetch_size '500');
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_foreign_server WHERE srvname = 'shard_node_2') THEN
        CREATE SERVER shard_node_2
            FOREIGN DATA WRAPPER postgres_fdw
            OPTIONS (host 'db-shard-2', port '5432', dbname 'logistik_shard', fetch_size '500');
    END IF;
END $$;

GRANT USAGE ON FOREIGN SERVER shard_node_1 TO PUBLIC;
GRANT USAGE ON FOREIGN SERVER shard_node_2 TO PUBLIC;

CREATE USER MAPPING IF NOT EXISTS FOR PUBLIC
    SERVER shard_node_1
    OPTIONS (user 'logistik', password 'logistik_dr_pass');

CREATE USER MAPPING IF NOT EXISTS FOR PUBLIC
    SERVER shard_node_2
    OPTIONS (user 'logistik', password 'logistik_dr_pass');

-- 2. Tabel Induk Declarative Hash Partitioning (Sharding Otomatis oleh Engine PostgreSQL)
CREATE TABLE IF NOT EXISTS sharded_shipments (
    code              TEXT NOT NULL,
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
    created_at        TIMESTAMPTZ NOT NULL,
    updated_at        TIMESTAMPTZ NOT NULL
) PARTITION BY HASH (code);

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_class WHERE relname = 'sharded_shipments_p0') THEN
        CREATE FOREIGN TABLE sharded_shipments_p0
            PARTITION OF sharded_shipments FOR VALUES WITH (MODULUS 2, REMAINDER 0)
            SERVER shard_node_1
            OPTIONS (schema_name 'public', table_name 'shipments_shard_data');
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_class WHERE relname = 'sharded_shipments_p1') THEN
        CREATE FOREIGN TABLE sharded_shipments_p1
            PARTITION OF sharded_shipments FOR VALUES WITH (MODULUS 2, REMAINDER 1)
            SERVER shard_node_2
            OPTIONS (schema_name 'public', table_name 'shipments_shard_data');
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS sharded_tracking_events (
    id                BIGINT NOT NULL,
    shipment_code     TEXT NOT NULL,
    status            TEXT NOT NULL,
    location          TEXT,
    description       TEXT,
    recorded_at       TIMESTAMPTZ NOT NULL
) PARTITION BY HASH (shipment_code);

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_class WHERE relname = 'sharded_tracking_events_p0') THEN
        CREATE FOREIGN TABLE sharded_tracking_events_p0
            PARTITION OF sharded_tracking_events FOR VALUES WITH (MODULUS 2, REMAINDER 0)
            SERVER shard_node_1
            OPTIONS (schema_name 'public', table_name 'tracking_events_shard_data');
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_class WHERE relname = 'sharded_tracking_events_p1') THEN
        CREATE FOREIGN TABLE sharded_tracking_events_p1
            PARTITION OF sharded_tracking_events FOR VALUES WITH (MODULUS 2, REMAINDER 1)
            SERVER shard_node_2
            OPTIONS (schema_name 'public', table_name 'tracking_events_shard_data');
    END IF;
END $$;

GRANT SELECT, INSERT, UPDATE, DELETE ON sharded_shipments TO PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON sharded_shipments_p0 TO PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON sharded_shipments_p1 TO PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON sharded_tracking_events TO PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON sharded_tracking_events_p0 TO PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON sharded_tracking_events_p1 TO PUBLIC;

-- 3. Trigger Sinkron Otomatis: Setiap transaksi INSERT/UPDATE/DELETE di shipments & tracking_events
--    otomatis di-route oleh PostgreSQL Hash Partitioner ke lacakin-db-shard-1 atau lacakin-db-shard-2
CREATE OR REPLACE FUNCTION fn_auto_route_shipment_shard()
RETURNS TRIGGER LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
    BEGIN
        IF TG_OP = 'DELETE' THEN
            DELETE FROM sharded_shipments WHERE code = OLD.code;
            RETURN OLD;
        END IF;

        IF TG_OP = 'UPDATE' THEN
            DELETE FROM sharded_shipments WHERE code = OLD.code;
        END IF;

        IF NEW.deleted_at IS NULL THEN
            INSERT INTO sharded_shipments (
                code, service_code, channel, current_status, payment_status,
                origin_city_id, dest_city_id, origin_hub_id, dest_hub_id,
                weight_kg, total_cost, created_at, updated_at
            ) VALUES (
                NEW.code, COALESCE(NEW.service_code, 'REG'), COALESCE(NEW.channel, 'ONLINE'),
                NEW.current_status, COALESCE(NEW.payment_status, 'PAID'),
                NEW.origin_city_id, NEW.dest_city_id, NEW.origin_hub_id, NEW.dest_hub_id,
                NEW.weight_kg, COALESCE(NEW.total_cost, 0),
                COALESCE(NEW.created_at, clock_timestamp()), COALESCE(NEW.updated_at, clock_timestamp())
            );
        END IF;
    EXCEPTION WHEN OTHERS THEN
        RAISE WARNING '[auto-shard] gagal sinkronisasi resi % ke worker shard: %', COALESCE(NEW.code, OLD.code), SQLERRM;
    END;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_auto_shard_shipments ON shipments;
CREATE TRIGGER trg_auto_shard_shipments
    AFTER INSERT OR UPDATE OR DELETE ON shipments
    FOR EACH ROW EXECUTE FUNCTION fn_auto_route_shipment_shard();

CREATE OR REPLACE FUNCTION fn_auto_route_event_shard()
RETURNS TRIGGER LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
    BEGIN
        IF TG_OP = 'DELETE' THEN
            DELETE FROM sharded_tracking_events WHERE shipment_code = OLD.shipment_code AND id = OLD.id;
            RETURN OLD;
        END IF;

        INSERT INTO sharded_tracking_events (id, shipment_code, status, location, description, recorded_at)
        VALUES (NEW.id, NEW.shipment_code, NEW.status, NEW.location, NEW.notes, COALESCE(NEW.recorded_at, clock_timestamp()));
    EXCEPTION WHEN OTHERS THEN
        RAISE WARNING '[auto-shard] gagal sinkronisasi event % ke worker shard: %', COALESCE(NEW.id, OLD.id), SQLERRM;
    END;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_auto_shard_events ON tracking_events;
CREATE TRIGGER trg_auto_shard_events
    AFTER INSERT OR DELETE ON tracking_events
    FOR EACH ROW EXECUTE FUNCTION fn_auto_route_event_shard();

-- 4. Backfill seluruh data yang sudah ada secara otomatis ke Shard 1 & Shard 2 (idempotent)
DO $$
BEGIN
    DELETE FROM sharded_tracking_events;
    DELETE FROM sharded_shipments;

    INSERT INTO sharded_shipments (
        code, service_code, channel, current_status, payment_status,
        origin_city_id, dest_city_id, origin_hub_id, dest_hub_id,
        weight_kg, total_cost, created_at, updated_at
    )
    SELECT
        code, COALESCE(service_code, 'REG'), COALESCE(channel, 'ONLINE'),
        current_status, COALESCE(payment_status, 'PAID'),
        origin_city_id, dest_city_id, origin_hub_id, dest_hub_id,
        weight_kg, COALESCE(total_cost, 0),
        COALESCE(created_at, clock_timestamp()), COALESCE(updated_at, clock_timestamp())
    FROM shipments
    WHERE deleted_at IS NULL;

    INSERT INTO sharded_tracking_events (id, shipment_code, status, location, description, recorded_at)
    SELECT te.id, te.shipment_code, te.status, te.location, te.notes, COALESCE(te.recorded_at, clock_timestamp())
    FROM tracking_events te
    JOIN shipments s ON s.code = te.shipment_code
    WHERE s.deleted_at IS NULL;
EXCEPTION WHEN OTHERS THEN
    RAISE WARNING '[auto-shard] backfill dilewati sementara (worker shard belum siap): %', SQLERRM;
END $$;

COMMIT;
