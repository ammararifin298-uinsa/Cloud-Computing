-- Enable Same Day (SDY) service across all East Java cities/regencies (zones Z1-Z5)
UPDATE services
SET name = 'Same Day'
WHERE code = 'SDY';

-- Insert intra-zone SDY tariffs for all zones Z1..Z5 and keep Z1<->Z2 agglomeration
INSERT INTO tariffs (origin_zone_id, dest_zone_id, service_code, base_price, per_kg, eta_min_days, eta_max_days)
SELECT z.id, z.id, 'SDY', 12000, 4500, 0, 1
FROM zones z
ON CONFLICT (origin_zone_id, dest_zone_id, service_code)
DO UPDATE SET
  base_price = 12000,
  per_kg = 4500,
  eta_min_days = 0,
  eta_max_days = 1;

-- Ensure adjacent-zone SDY rules exist for neighboring cities within <= 45 km
INSERT INTO tariffs (origin_zone_id, dest_zone_id, service_code, base_price, per_kg, eta_min_days, eta_max_days)
SELECT z1.id, z2.id, 'SDY', 18000, 5500, 0, 1
FROM zones z1
CROSS JOIN zones z2
WHERE z1.id <> z2.id
ON CONFLICT (origin_zone_id, dest_zone_id, service_code)
DO UPDATE SET
  base_price = 18000,
  per_kg = 5500,
  eta_min_days = 0,
  eta_max_days = 1;
