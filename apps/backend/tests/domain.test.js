import assert from "node:assert/strict";
import test from "node:test";
import { ShipmentStateMachine } from "../src/domain/shipmentState.js";
import { TariffCalculator } from "../src/domain/tariffCalculator.js";
import { ResiGenerator } from "../src/domain/resiGenerator.js";
import { assertCanMutate } from "../src/core/scope.js";
import {
  hashPassword,
  maskNik,
  maskPhone,
  validateMediaMagicBytes,
  verifyPassword,
} from "../src/core/security.js";

test("ShipmentStateMachine: allows valid transition and blocks terminal/regression", () => {
  assert.equal(ShipmentStateMachine.validate("BOOKED", "DIPICKUP", "kurir"), true);
  assert.equal(ShipmentStateMachine.validate("DIPICKUP", "DITERIMA", "operator"), true);
  assert.equal(ShipmentStateMachine.validate("DITERIMA", "DISIMPAN", "operator"), true);
  assert.equal(ShipmentStateMachine.validate("DIKIRIM", "SELESAI", "kurir"), true);
  assert.equal(ShipmentStateMachine.validate("BOOKED", "BATAL", "operator"), false);

  assert.throws(
    () => ShipmentStateMachine.validate("SELESAI", "DITERIMA", "superadmin"),
    /bersifat final/
  );
  assert.throws(
    () => ShipmentStateMachine.validate("BOOKED", "BATAL", "kurir"),
    /tidak berwenang/
  );
  assert.throws(
    () => ShipmentStateMachine.validate("DITERIMA", "SELESAI", "operator"),
    /Transisi status tidak valid/
  );
});

test("assertCanMutate: enforces hub and courier assignment scope (Anti-IDOR)", () => {
  const ship = {
    origin_hub_id: 1,
    dest_hub_id: 2,
    current_status: "BOOKED",
    channel: "ONLINE",
    payment_status: "PAID",
  };
  assert.doesNotThrow(() => assertCanMutate({ id: 10, role: "operator", hub_id: 1 }, ship, null));
  assert.throws(
    () => assertCanMutate({ id: 11, role: "operator", hub_id: 3 }, ship, null),
    /di luar cakupan hub/
  );
  assert.doesNotThrow(() => assertCanMutate({ id: 20, role: "kurir", hub_id: 1 }, ship, null));
  assert.throws(
    () => assertCanMutate({ id: 21, role: "kurir", hub_id: 2 }, ship, null),
    /bukan tugas Anda/
  );
  assert.throws(
    () =>
      assertCanMutate(
        { id: 20, role: "kurir", hub_id: 1 },
        { ...ship, payment_status: "UNPAID" },
        null
      ),
    /bukan tugas Anda/
  );
});

test("TariffCalculator: computes actual vs volumetric weight and insurance accurately", () => {
  const calc = new TariffCalculator();
  const rule = {
    service_code: "REG",
    service_name: "Reguler",
    volumetric_divisor: 6000,
    insurance_rate: 0.002,
    max_weight_kg: 50,
    base_price: 15000,
    per_kg: 5000,
    eta_min_days: 3,
    eta_max_days: 4,
  };

  // Actual 2.2 kg -> chargeable 3 kg -> 15000 + 2*5000 = 25000
  const q1 = calc.quote(rule, { weight_kg: 2.2 });
  assert.equal(q1.chargeable_weight_kg, 3);
  assert.equal(q1.shipping_cost, 25000);
  assert.equal(q1.insurance_cost, 0);

  // Volumetric 30x30x40 / 6000 = 6 kg > actual 2 kg -> 15000 + 5*5000 = 40000 + min 2500 ins
  const q2 = calc.quote(rule, {
    weight_kg: 2,
    length_cm: 30,
    width_cm: 30,
    height_cm: 40,
    declared_value: 1_000_000,
    use_insurance: true,
  });
  assert.equal(q2.volumetric_weight_kg, 6);
  assert.equal(q2.chargeable_weight_kg, 6);
  assert.equal(q2.shipping_cost, 40000);
  assert.equal(q2.insurance_cost, 2500);
  assert.equal(q2.total_cost, 42500);

  // Declared value above Rp 50.000.000 rejected; Rp 5.000.000 -> 10.000 ins
  const qInsHigh = calc.quote(rule, { weight_kg: 1, declared_value: 5_000_000, use_insurance: true });
  assert.equal(qInsHigh.insurance_cost, 10000);
  assert.throws(
    () => calc.quote(rule, { weight_kg: 1, declared_value: 55_000_000, use_insurance: true }),
    /maksimal pertanggungan/
  );

  assert.throws(() => calc.quote(rule, { weight_kg: 60 }), /melebihi batas maksimal/);

  // Auto-switch fleet rule: long item (120x5x5 cm) exceeds motorcycle 50 cm max side -> REG rejected, KRG uses Van
  assert.throws(
    () =>
      calc.quote(rule, {
        weight_kg: 2,
        length_cm: 120,
        width_cm: 5,
        height_cm: 5,
      }),
    /melebihi kapasitas Sepeda Motor/
  );

  const krgRule = {
    ...rule,
    service_code: "KRG",
    service_name: "Kargo",
    max_weight_kg: 200,
    base_price: 25000,
    per_kg: 4500,
  };
  const qKrg = calc.quote(krgRule, {
    origin_city_id: 1,
    dest_city_id: 2,
    weight_kg: 4,
    length_cm: 120,
    width_cm: 5,
    height_cm: 5,
  });
  assert.equal(qKrg.recommended_vehicle, "Mobil Van / Blind Van");
  assert.equal(qKrg.shipping_cost, 25000);
  assert.match(qKrg.transport_mode_label, /Lintas Hub: Truk Box Antar Kota/);
});

test("ResiGenerator: formats deterministic LCK-{SVC}-YYMMDD-NNNNNC in WIB with valid Luhn check digit", () => {
  // 2026-11-23 17:30 UTC = 2026-11-24 00:30 WIB (rolls over at midnight WIB, not 07:00 WIB)
  const wibMidnight = new Date("2026-11-23T17:30:00Z");
  assert.equal(ResiGenerator.toWibDateString(wibMidnight), "2026-11-24");
  const code = ResiGenerator.formatResi(wibMidnight, 42, "EXP");
  assert.match(code, /^LCK-EXP-261124-00042\d$/);
  assert.equal(ResiGenerator.verifyLuhn(code), true);
  assert.equal(ResiGenerator.verifyLuhn("LOG-261123-000422"), true);
  // Corrupt last digit -> Luhn fails
  const bad = code.slice(0, -1) + ((Number(code.slice(-1)) + 1) % 10);
  assert.equal(ResiGenerator.verifyLuhn(bad), false);
});

test("Security: password hashing, PII masking, and upload magic-bytes block SVG/HTML XSS", () => {
  const hashed = hashPassword("rahasia123", 10_000);
  assert.equal(verifyPassword("rahasia123", hashed), true);
  assert.equal(verifyPassword("salah123", hashed), false);

  assert.equal(maskNik("3578010101900001"), "3578********0001");
  assert.equal(maskPhone("081234567890"), "0812*****890");

  const png = Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a, 0x00]);
  assert.deepEqual(validateMediaMagicBytes(png), { ext: ".png", mime: "image/png" });

  const jpg = Buffer.from([0xff, 0xd8, 0xff, 0xe0, 0x00, 0x10, 0x4a, 0x46]);
  assert.deepEqual(validateMediaMagicBytes(jpg), { ext: ".jpg", mime: "image/jpeg" });

  const svgXss = Buffer.from('<svg onload="alert(1)"></svg>');
  assert.throws(() => validateMediaMagicBytes(svgXss, true), /Format file tidak diizinkan/);

  const htmlXss = Buffer.from("<html><script>alert(1)</script></html>");
  assert.throws(() => validateMediaMagicBytes(htmlXss, true), /Format file tidak diizinkan/);
});

test("Boundary audit: weight/dimension fleet switching, KRG monotonicity, SDY 45km cap, and GAGAL_KIRIM retries", () => {
  const calc = new TariffCalculator();
  const regRule = {
    service_code: "REG",
    service_name: "Reguler",
    origin_city: "Surabaya",
    dest_city: "Sidoarjo",
    base_price: 9000,
    per_kg: 3000,
    volumetric_divisor: 6000,
    insurance_rate: 0.002,
    max_weight_kg: 50,
    eta_min_days: 1,
    eta_max_days: 2,
  };
  const krgRule = {
    service_code: "KRG",
    service_name: "Kargo",
    origin_city: "Surabaya",
    dest_city: "Sidoarjo",
    base_price: 25000,
    per_kg: 4500,
    volumetric_divisor: 6000,
    insurance_rate: 0.002,
    max_weight_kg: 200,
    eta_min_days: 1,
    eta_max_days: 2,
  };
  const sdyFarRule = {
    service_code: "SDY",
    service_name: "Same Day",
    origin_city: "Surabaya",
    dest_city: "Banyuwangi",
    base_price: 18000,
    per_kg: 4000,
    volumetric_divisor: 5000,
    insurance_rate: 0.003,
    max_weight_kg: 20,
    eta_min_days: 0,
    eta_max_days: 1,
  };

  // Weight 20 kg & side 50 cm allowed for motor; 20.1 kg or 51 cm rejected -> Kargo
  assert.equal(calc.quote(regRule, { weight_kg: 20, length_cm: 50, width_cm: 20, height_cm: 20 }).chargeable_weight_kg, 20);
  assert.throws(() => calc.quote(regRule, { weight_kg: 20.1, length_cm: 20, width_cm: 20, height_cm: 20 }), /dialihkan ke layanan Kargo/);
  assert.throws(() => calc.quote(regRule, { weight_kg: 3, length_cm: 51, width_cm: 10, height_cm: 10 }), /dialihkan ke layanan Kargo/);

  // KRG 5 kg vs 6 kg vs 100 kg vs 101 kg (strictly monotonic) and > 200 kg rejected
  const k5 = calc.quote(krgRule, { weight_kg: 5, origin_city_id: 1, dest_city_id: 2 });
  const k6 = calc.quote(krgRule, { weight_kg: 6, origin_city_id: 1, dest_city_id: 2 });
  const k100 = calc.quote(krgRule, { weight_kg: 100, origin_city_id: 1, dest_city_id: 2 });
  const k101 = calc.quote(krgRule, { weight_kg: 101, origin_city_id: 1, dest_city_id: 2 });
  assert.equal(k5.shipping_cost, 25000);
  assert.equal(k6.shipping_cost, 29500);
  assert.ok(k101.shipping_cost >= k100.shipping_cost, "101 kg cargo must not be cheaper than 100 kg");
  assert.throws(() => calc.quote(krgRule, { weight_kg: 201 }), /melebihi batas maksimal/);

  // SDY > 45 km rejected (before cutoff 10:00 WIB)
  const morningWib = new Date("2026-11-27T03:00:00Z"); // 10:00 WIB
  const afternoonWib = new Date("2026-11-27T08:05:00Z"); // 15:05 WIB
  assert.throws(
    () => calc.quote(sdyFarRule, { weight_kg: 2, origin_city_id: 1, dest_city_id: 38, now: morningWib }),
    /maksimal 45 km/
  );

  // SDY cutoff >= 15:00 WIB rejected
  const sdyNearRule = { ...sdyFarRule, origin_city: "Surabaya", dest_city: "Sidoarjo" };
  assert.throws(
    () => calc.quote(sdyNearRule, { weight_kg: 2, origin_city_id: 1, dest_city_id: 2, now: afternoonWib }),
    /15:00 WIB/
  );

  // SDY pricing monotonicity: INTRA_DISTRICT <= INTRA_CITY < INTER_CITY and extra_kg_cost applied in all 3 zones
  const sdyIntraDist = calc.quote(sdyNearRule, {
    weight_kg: 3,
    origin_city_id: 1,
    dest_city_id: 1,
    origin_district_id: 10,
    dest_district_id: 10,
    now: morningWib,
  });
  const sdyIntraCity = calc.quote(sdyNearRule, {
    weight_kg: 3,
    origin_city_id: 1,
    dest_city_id: 1,
    origin_district_id: 10,
    dest_district_id: 23,
    now: morningWib,
  });
  const sdyInterCity = calc.quote(sdyNearRule, {
    weight_kg: 3,
    origin_city_id: 1,
    dest_city_id: 2,
    now: morningWib,
  });
  assert.equal(sdyIntraDist.extra_kg_cost, 8000);
  assert.equal(sdyIntraCity.extra_kg_cost, 8000);
  assert.equal(sdyInterCity.extra_kg_cost, 8000);
  assert.ok(sdyIntraDist.shipping_cost <= sdyIntraCity.shipping_cost, "INTRA_DISTRICT must be <= INTRA_CITY");
  assert.ok(sdyIntraCity.shipping_cost < sdyInterCity.shipping_cost, "INTRA_CITY must be cheaper than INTER_CITY");

  // Archipelago routes (Bawean Gresik / Kepulauan Sumenep) blocked for EXP and SDY, allowed for REG
  const expRule = { ...regRule, service_code: "EXP", service_name: "Express", base_price: 14000, per_kg: 4500 };
  assert.throws(
    () => calc.quote(expRule, { weight_kg: 2, origin_city_id: 1, dest_city_id: 3, dest_district_name: "Sangkapura" }),
    /rute kepulauan/
  );
  assert.throws(
    () => calc.quote(sdyNearRule, { weight_kg: 2, origin_city_id: 1, dest_city_id: 38, dest_district_name: "Masalembu", now: morningWib }),
    /rute kepulauan/
  );
  assert.doesNotThrow(
    () => calc.quote(regRule, { weight_kg: 2, origin_city_id: 1, dest_city_id: 3, dest_district_name: "Sangkapura" })
  );

  // State machine retry loop, hybrid SDY/intra-city flow & illegal transitions
  assert.equal(ShipmentStateMachine.validate("DIKIRIM", "GAGAL_KIRIM", "kurir"), true);
  assert.equal(ShipmentStateMachine.validate("GAGAL_KIRIM", "DISIMPAN", "operator"), true);
  assert.equal(ShipmentStateMachine.validate("GAGAL_KIRIM", "DIKIRIM", "kurir"), true);
  assert.equal(ShipmentStateMachine.validate("DIPICKUP", "DIKIRIM", "kurir", { serviceCode: "SDY", sameCity: true }), true);
  assert.throws(
    () => ShipmentStateMachine.validate("DIPICKUP", "DIKIRIM", "kurir", { serviceCode: "REG", sameCity: false }),
    /hanya tersedia untuk layanan Same Day/
  );
  assert.equal(ShipmentStateMachine.validate("DITERIMA", "DIKIRIM", "operator", { serviceCode: "REG", sameCity: true }), true);
  assert.throws(
    () => ShipmentStateMachine.validate("DITERIMA", "DIKIRIM", "operator", { serviceCode: "REG", sameCity: false }),
    /lintas hub/
  );
  assert.throws(() => ShipmentStateMachine.validate("BOOKED", "SELESAI", "superadmin"), /Transisi status tidak valid/);
  assert.throws(() => ShipmentStateMachine.validate("BATAL", "DITERIMA", "superadmin"), /bersifat final/);
});
