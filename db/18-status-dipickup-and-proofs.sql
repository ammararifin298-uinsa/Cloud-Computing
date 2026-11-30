-- =============================================================================
-- LacakIn v2.5 - Status DIPICKUP (Sudah Dipickup Kurir) Terpisah dari DITERIMA
-- + Pembersihan 2 baris dummy proof 1x1 hijau pada LCK-REG-261123-000711
-- =============================================================================

BEGIN;

INSERT INTO shipment_statuses (code, label, sort_order, is_terminal)
VALUES ('DIPICKUP', 'Sudah Dipickup Kurir', 2, FALSE)
ON CONFLICT (code) DO UPDATE SET label = EXCLUDED.label, sort_order = EXCLUDED.sort_order;

UPDATE shipment_statuses SET label = 'Menunggu Pickup Kurir', sort_order = 1 WHERE code = 'BOOKED';
UPDATE shipment_statuses SET label = 'Diterima di Gerai',     sort_order = 3 WHERE code = 'DITERIMA';
UPDATE shipment_statuses SET sort_order = 4 WHERE code = 'DISIMPAN';
UPDATE shipment_statuses SET sort_order = 5 WHERE code = 'DALAM_PERJALANAN';
UPDATE shipment_statuses SET sort_order = 6 WHERE code = 'DIKIRIM';
UPDATE shipment_statuses SET sort_order = 7 WHERE code = 'GAGAL_KIRIM';
UPDATE shipment_statuses SET sort_order = 8 WHERE code = 'RETUR';
UPDATE shipment_statuses SET sort_order = 9 WHERE code = 'BATAL';
UPDATE shipment_statuses SET sort_order = 10 WHERE code = 'SELESAI';

INSERT INTO allowed_transitions (from_status, to_status, allowed_roles, requires_proof) VALUES
    ('BOOKED',   'DIPICKUP', '{kurir,operator,admin,superadmin}', FALSE),
    ('DIPICKUP', 'DITERIMA', '{kurir,operator,admin,superadmin}', FALSE),
    ('DIPICKUP', 'DISIMPAN', '{operator,admin,superadmin}',       FALSE)
ON CONFLICT (from_status, to_status) DO UPDATE SET allowed_roles = EXCLUDED.allowed_roles;

DELETE FROM proofs
WHERE object_key IN (
    '948200275b3245b8b416ee565ac4fb82.png',
    'c6db9fbbd6154a2f9776887a11e350f6.png'
);

COMMIT;
