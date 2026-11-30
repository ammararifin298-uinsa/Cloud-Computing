-- =============================================================================
-- LacakIn v2.5 - Sinkronisasi & Penyelarasan Seed Data (Idempotent)
-- 1. Selaraskan tabel allowed_transitions dengan state machine hybrid (SDY & intra-city)
-- 2. Bebaskan shipment_assignments lama yang masih is_active=TRUE pada status hub/terminal
-- 3. Lengkapi kolom profil HR/rekening/kontak darurat/NPWP yang masih kosong
-- =============================================================================

BEGIN;

-- 1. Tambah transisi hybrid (Same Day DIPICKUP -> DIKIRIM, dan Intra-City DITERIMA -> DIKIRIM)
INSERT INTO allowed_transitions (from_status, to_status, allowed_roles, requires_proof) VALUES
    ('DIPICKUP', 'DIKIRIM', ARRAY['kurir','operator','admin','superadmin'], FALSE),
    ('DITERIMA', 'DIKIRIM', ARRAY['operator','kurir','admin','superadmin'], FALSE)
ON CONFLICT (from_status, to_status) DO UPDATE
    SET allowed_roles = EXCLUDED.allowed_roles;

-- 2. Bebaskan penugasan kurir yang sudah lewat fase pickup/delivery agar kapasitas kurir akurat
UPDATE shipment_assignments sa
SET is_active = FALSE,
    unassigned_at = COALESCE(sa.unassigned_at, clock_timestamp())
FROM shipments s
WHERE sa.shipment_code = s.code
  AND sa.is_active = TRUE
  AND (
      s.current_status IN ('DITERIMA', 'DISIMPAN', 'DALAM_PERJALANAN', 'SELESAI', 'BATAL', 'RETUR')
      OR (s.current_status = 'BOOKED' AND s.channel = 'LOKET')
  );

-- 3. Lengkapi NPWP untuk seluruh pegawai berstatus approved yang belum memiliki NPWP
UPDATE users
SET npwp = '91.' || lpad((100 + id)::text, 3, '0') || '.' || lpad((200 + id * 7)::text, 3, '0') || '.4-619.000'
WHERE review_status = 'approved'
  AND (npwp IS NULL OR trim(npwp) = '');

-- 4. Lengkapi data profil dasar (tanggal/tempat lahir, gender, bank, kontak darurat) yang masih NULL
UPDATE users
SET
    birth_date = COALESCE(birth_date, DATE '1999-08-17'),
    birth_place = COALESCE(NULLIF(trim(birth_place), ''), 'Surabaya'),
    gender = COALESCE(NULLIF(trim(gender), ''), 'L'),
    education_last = COALESCE(NULLIF(trim(education_last), ''), 'SMA/SMK'),
    address_domicile = COALESCE(NULLIF(trim(address_domicile), ''), street_address, 'Jl. Rungkut Industri Raya No. 12, Surabaya'),
    bank_name = COALESCE(NULLIF(trim(bank_name), ''), 'BCA'),
    bank_account = COALESCE(NULLIF(trim(bank_account), ''), '8290' || lpad(id::text, 6, '0')),
    bank_holder = COALESCE(NULLIF(trim(bank_holder), ''), full_name),
    emergency_contact_name = COALESCE(NULLIF(trim(emergency_contact_name), ''), 'Keluarga ' || split_part(full_name, ' ', 1)),
    emergency_contact_relation = COALESCE(NULLIF(trim(emergency_contact_relation), ''), 'Orang Tua'),
    emergency_contact_phone = COALESCE(NULLIF(trim(emergency_contact_phone), ''), '08123456' || lpad(id::text, 4, '0'))
WHERE birth_date IS NULL
   OR birth_place IS NULL
   OR gender IS NULL
   OR bank_name IS NULL
   OR bank_account IS NULL
   OR emergency_contact_name IS NULL;

-- 5. Pastikan tracking_events yang sudah punya bukti foto aktif berstatus proof_status = 'VERIFIED'
UPDATE tracking_events te
SET proof_status = 'VERIFIED'
WHERE te.proof_status <> 'VERIFIED'
  AND EXISTS (
      SELECT 1 FROM proofs p
      WHERE p.event_id = te.id AND p.deleted_at IS NULL
  );

COMMIT;
