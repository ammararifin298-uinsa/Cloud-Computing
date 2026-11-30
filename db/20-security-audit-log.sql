-- Enforce true append-only immutability on audit_log (Audit Finding T8)
CREATE OR REPLACE FUNCTION audit_log_immutable() RETURNS trigger AS $$
BEGIN
  RAISE EXCEPTION 'audit_log bersifat append-only dan tidak dapat diubah atau dihapus';
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_audit_immutable ON audit_log;
CREATE TRIGGER trg_audit_immutable
  BEFORE UPDATE OR DELETE ON audit_log
  FOR EACH ROW EXECUTE FUNCTION audit_log_immutable();

-- Performance indexes for hub-scoped queries (Audit Finding S10)
CREATE INDEX IF NOT EXISTS idx_shipments_origin_hub ON shipments(origin_hub_id);
CREATE INDEX IF NOT EXISTS idx_shipments_dest_hub ON shipments(dest_hub_id);
CREATE INDEX IF NOT EXISTS idx_tracking_events_hub ON tracking_events(hub_id);
CREATE INDEX IF NOT EXISTS idx_shipment_assignments_hub ON shipment_assignments(hub_id);

