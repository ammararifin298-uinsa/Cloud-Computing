-- =============================================================================
-- LacakIn v2 - Kelengkapan Gerai & Hub di Seluruh 38 Kabupaten/Kota Jawa Timur
-- Menambahkan 22 gerai/hub lokal untuk kabupaten/kota yang sebelumnya belum
-- memiliki entri di tabel `hubs` (total: 32 + 22 = 54 titik hub/gerai di 38 kab/kota).
-- =============================================================================

BEGIN;

INSERT INTO hubs (code, name, kind, city_id, is_active) VALUES
    ('PCT-LK01', 'Loket Pacitan Kota',              'LOKET',  1, TRUE),
    ('PNG-LK01', 'Loket Ponorogo Kota',             'LOKET',  2, TRUE),
    ('TRG-LK01', 'Loket Trenggalek Kota',           'LOKET',  3, TRUE),
    ('TLG-LK01', 'Loket Tulungagung Kota',          'LOKET',  4, TRUE),
    ('BLT-LK02', 'Loket Kanigoro, Kab. Blitar',     'LOKET',  5, TRUE),
    ('KDR-LK02', 'Loket Pare, Kab. Kediri',         'LOKET',  6, TRUE),
    ('LMJ-LK01', 'Loket Lumajang Kota',             'LOKET',  8, TRUE),
    ('BDW-LK01', 'Loket Bondowoso Kota',            'LOKET', 11, TRUE),
    ('STB-LK01', 'Loket Situbondo Kota',            'LOKET', 12, TRUE),
    ('PBL-LK01', 'Loket Kraksaan, Kab. Probolinggo','LOKET', 13, TRUE),
    ('NGJ-LK01', 'Loket Nganjuk Kota',              'LOKET', 18, TRUE),
    ('MAD-LK02', 'Loket Caruban, Kab. Madiun',      'LOKET', 19, TRUE),
    ('MGT-LK01', 'Loket Magetan Kota',              'LOKET', 20, TRUE),
    ('NGW-LK01', 'Loket Ngawi Kota',                'LOKET', 21, TRUE),
    ('TBN-LK01', 'Loket Tuban Kota',                'LOKET', 23, TRUE),
    ('LMG-LK01', 'Loket Lamongan Kota',             'LOKET', 24, TRUE),
    ('BKL-LK01', 'Loket Bangkalan Kota',            'LOKET', 26, TRUE),
    ('SPG-LK01', 'Loket Sampang Kota',              'LOKET', 27, TRUE),
    ('SMN-LK01', 'Loket Sumenep Kota',              'LOKET', 29, TRUE),
    ('BLT-LK01', 'Loket Blitar Kota',               'LOKET', 31, TRUE),
    ('PSR-LK01', 'Loket Pasuruan Kota',             'LOKET', 34, TRUE),
    ('BTU-LK01', 'Loket Batu Kota',                 'LOKET', 38, TRUE)
ON CONFLICT (code) DO NOTHING;

COMMIT;
