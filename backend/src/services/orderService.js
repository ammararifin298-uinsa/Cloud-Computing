import { NotFoundError, ValidationError } from "../domain/errors.js";
import { recommendVehicle } from "../domain/eastJavaGeo.js";
import { auditBus } from "../domain/eventBus.js";
import { ResiGenerator } from "../domain/resiGenerator.js";
import { TariffCalculator } from "../domain/tariffCalculator.js";
import { withReadClient, withWriteTx } from "../infra/db.js";
import { redisGetJson, redisSetJson } from "../infra/redis.js";
import { IdempotencyService } from "./idempotencyService.js";

const calculator = new TariffCalculator();
const MAX_COD_VALUE = 2_000_000;
const MAX_ACTIVE_COD_PER_PHONE = 2;
let refCache = { data: null, expiresAt: 0 };

export async function findBestRegionalCourier(client, { originCityId, originHubId, recommendedVehicle }) {
  // Serialize concurrent auto-assignments within the same hub/city to prevent double-assignment
  const lockScope = `assign_hub_${originHubId || originCityId || "global"}`;
  await client.query("SELECT pg_advisory_xact_lock(hashtext($1))", [lockScope]);

  const rec = String(recommendedVehicle || "Sepeda Motor").toLowerCase();
  const requiresFourWheel = rec.includes("pick up") || rec.includes("van");
  const fleetStrictClause = requiresFourWheel
    ? "AND COALESCE(u.vehicle_type, '') NOT ILIKE '%Motor%'"
    : "";
  const res = await client.query(
    `SELECT u.id, u.full_name, u.employee_code, u.phone, u.vehicle_type,
            COUNT(sa.id) FILTER (WHERE sa.is_active) AS active_load
     FROM users u
     LEFT JOIN hubs h ON h.id = u.hub_id
     LEFT JOIN shipment_assignments sa ON sa.courier_id = u.id AND sa.is_active = TRUE
     WHERE u.role = 'kurir'
       AND u.is_active = TRUE
       AND (u.city_id = $1 OR u.hub_id = $2 OR h.city_id = $1)
       ${fleetStrictClause}
     GROUP BY u.id
     HAVING COUNT(sa.id) FILTER (WHERE sa.is_active) < (
       CASE WHEN COALESCE(u.vehicle_type, '') ILIKE '%Motor%' THEN 15 ELSE 30 END
     )
     ORDER BY
       (CASE WHEN u.city_id = $1 THEN 0 ELSE 1 END),
       (CASE
          WHEN $3 LIKE '%pick up%' AND COALESCE(u.vehicle_type, '') ILIKE '%Pick Up%' THEN 0
          WHEN $3 LIKE '%van%' AND COALESCE(u.vehicle_type, '') ILIKE '%Van%' THEN 0
          WHEN $3 LIKE '%motor%' AND COALESCE(u.vehicle_type, '') ILIKE '%Motor%' THEN 0
          WHEN $3 LIKE '%pick up%' AND COALESCE(u.vehicle_type, '') NOT ILIKE '%Motor%' THEN 1
          WHEN $3 LIKE '%van%' AND COALESCE(u.vehicle_type, '') NOT ILIKE '%Motor%' THEN 1
          ELSE 2
        END),
       active_load ASC,
       u.id ASC
     LIMIT 1`,
    [originCityId, originHubId, rec]
  );
  return res.rows[0] || null;
}

export class OrderService {
  static async getReferenceData() {
    const now = Date.now();
    if (refCache.data && now < refCache.expiresAt) return refCache.data;

    // Shared Redis RAM cache across all tracking-service replicas (read-only reference data)
    const redisHit = await redisGetJson("lacakin:ref:v1");
    if (redisHit) {
      refCache = { data: redisHit, expiresAt: now + 60_000 };
      return redisHit;
    }

    const data = await withReadClient(async (client) => {
      const [cities, hubs, services] = await Promise.all([
        client.query(
          `SELECT c.id, c.code, c.name, c.type, c.zone_id, z.code AS zone_code, z.name AS zone_name
           FROM cities c JOIN zones z ON z.id = c.zone_id
           ORDER BY c.type DESC, c.name ASC`
        ),
        client.query(
          `SELECT h.id, h.code, h.name, h.kind, h.city_id, c.name AS city_name
           FROM hubs h JOIN cities c ON c.id = h.city_id
           WHERE h.is_active = TRUE
           ORDER BY h.kind ASC, h.name ASC`
        ),
        client.query(
          `SELECT code, name, volumetric_divisor, insurance_rate, max_weight_kg
           FROM services ORDER BY code ASC`
        ),
      ]);
      return {
        cities: cities.rows,
        hubs: hubs.rows,
        services: services.rows,
      };
    });

    refCache = { data, expiresAt: now + 60_000 };
    await redisSetJson("lacakin:ref:v1", data, 120);
    return data;
  }

  static async getDistricts(cityId) {
    return withReadClient(async (client) => {
      const res = await client.query(
        `SELECT id, city_id, code, name
         FROM districts
         WHERE city_id = $1
         ORDER BY name ASC`,
        [cityId]
      );
      return res.rows;
    });
  }

  static async getVillages(districtId) {
    return withReadClient(async (client) => {
      const res = await client.query(
        `SELECT id, district_id, code, name, type, postal_code
         FROM villages
         WHERE district_id = $1
         ORDER BY name ASC`,
        [districtId]
      );
      return res.rows;
    });
  }

  static async getVehicleModels(vehicleType = null) {
    return withReadClient(async (client) => {
      if (vehicleType) {
        const res = await client.query(
          `SELECT id, vehicle_type, brand, model, min_year
           FROM vehicle_models
           WHERE is_active = TRUE AND vehicle_type = $1
           ORDER BY brand ASC, model ASC`,
          [vehicleType]
        );
        return res.rows;
      }
      const res = await client.query(
        `SELECT id, vehicle_type, brand, model, min_year
         FROM vehicle_models
         WHERE is_active = TRUE
         ORDER BY vehicle_type ASC, brand ASC, model ASC`
      );
      return res.rows;
    });
  }

  static async quoteTariff(input) {
    const { rows, originDistrictName, destDistrictName } = await withReadClient(async (client) => {
      const params = [input.origin_city_id, input.dest_city_id];
      let filterSql = "";
      if (input.service_code) {
        params.push(input.service_code.toUpperCase());
        filterSql = "AND t.service_code = $3";
      }
      const [res, origDistRes, destDistRes] = await Promise.all([
        client.query(
          `SELECT t.service_code, s.name AS service_name, s.volumetric_divisor,
                  s.insurance_rate, s.max_weight_kg, t.base_price, t.per_kg,
                  t.eta_min_days, t.eta_max_days,
                  o.name AS origin_city, d.name AS dest_city
           FROM tariffs t
           JOIN services s ON s.code = t.service_code
           JOIN cities o   ON o.zone_id = t.origin_zone_id AND o.id = $1
           JOIN cities d   ON d.zone_id = t.dest_zone_id   AND d.id = $2
           WHERE 1=1 ${filterSql}
           ORDER BY t.base_price ASC`,
          params
        ),
        input.origin_district_id
          ? client.query("SELECT name FROM districts WHERE id = $1", [input.origin_district_id])
          : Promise.resolve({ rows: [] }),
        input.dest_district_id
          ? client.query("SELECT name FROM districts WHERE id = $1", [input.dest_district_id])
          : Promise.resolve({ rows: [] }),
      ]);
      return {
        rows: res.rows,
        originDistrictName: origDistRes.rows[0]?.name || input.origin_district_name || null,
        destDistrictName: destDistRes.rows[0]?.name || input.dest_district_name || null,
      };
    });

    if (!rows.length) {
      throw new NotFoundError("Rute atau layanan pengiriman tidak tersedia untuk kota asal dan tujuan tersebut.");
    }

    const enrichedInput = {
      ...input,
      origin_district_name: originDistrictName,
      dest_district_name: destDistrictName,
    };

    const quotes = [];
    let firstErr = null;
    for (const r of rows) {
      try {
        quotes.push(calculator.quote(r, enrichedInput));
      } catch (err) {
        if (!firstErr) firstErr = err;
        // If caller requested a specific service_code, surface its exact validation error
        if (input.service_code) {
          throw err;
        }
      }
    }

    if (!quotes.length && firstErr) {
      throw firstErr;
    }

    return {
      origin_city: rows[0].origin_city,
      dest_city: rows[0].dest_city,
      route_scope: quotes[0]?.route_scope || "INTER_CITY",
      route_scope_label: quotes[0]?.route_scope_label || "Antar Kota atau Kabupaten",
      estimated_distance_km: quotes[0]?.estimated_distance_km ?? null,
      quotes,
    };
  }

  static async createOrder(input, actor, idempotencyKey = null) {
    const endpoint = "POST /api/orders";
    const reqHash = IdempotencyService.hashBody(input);

    return withWriteTx(async (client) => {
      if (idempotencyKey) {
        await client.query("SELECT pg_advisory_xact_lock(hashtext($1))", [idempotencyKey]);
      }
      const existing = await IdempotencyService.findExisting(client, idempotencyKey, endpoint, reqHash, actor?.id ?? null);
      if (existing) return existing.body;

      // 1. Recompute tariff authoritatively on server
      const tariffRes = await client.query(
        `SELECT t.service_code, s.name AS service_name, s.volumetric_divisor,
                s.insurance_rate, s.max_weight_kg, t.base_price, t.per_kg,
                t.eta_min_days, t.eta_max_days,
                o.name AS origin_city, d.name AS dest_city,
                oh.hub_id AS default_origin_hub_id, dh.hub_id AS dest_hub_id
         FROM tariffs t
         JOIN services s ON s.code = t.service_code
         JOIN cities o   ON o.zone_id = t.origin_zone_id AND o.id = $1
         JOIN cities d   ON d.zone_id = t.dest_zone_id   AND d.id = $2
         LEFT JOIN hub_coverage oh ON oh.city_id = o.id
         LEFT JOIN hub_coverage dh ON dh.city_id = d.id
         WHERE t.service_code = $3`,
        [input.origin_city_id, input.dest_city_id, input.service_code.toUpperCase()]
      );
      if (!tariffRes.rows.length) {
        throw new NotFoundError("Layanan tidak tersedia untuk rute kota asal dan tujuan ini.");
      }
      const rule = tariffRes.rows[0];
      const [origDistRes, destDistRes] = await Promise.all([
        input.origin_district_id
          ? client.query("SELECT name FROM districts WHERE id = $1", [input.origin_district_id])
          : Promise.resolve({ rows: [] }),
        input.dest_district_id
          ? client.query("SELECT name FROM districts WHERE id = $1", [input.dest_district_id])
          : Promise.resolve({ rows: [] }),
      ]);
      const quote = calculator.quote(rule, {
        ...input,
        origin_district_name: origDistRes.rows[0]?.name || input.origin_district_name || null,
        dest_district_name: destDistRes.rows[0]?.name || input.dest_district_name || null,
      });

      // 1b. COD anti-abuse & financial risk guardrails
      if (input.payment_status === "COD") {
        const declaredVal = Number(input.declared_value || 0);
        if (declaredVal > MAX_COD_VALUE || quote.total_cost > MAX_COD_VALUE) {
          throw new ValidationError(
            `Transaksi COD maksimal Rp ${MAX_COD_VALUE.toLocaleString("id-ID")}. Untuk nilai di atas batas tersebut, silakan gunakan pembayaran Online (QRIS atau Virtual Account).`
          );
        }
        const activeCodRes = await client.query(
          `SELECT COUNT(*)::int AS cnt
           FROM shipments
           WHERE payment_status = 'COD'
             AND sender_phone = $1
             AND current_status NOT IN ('SELESAI', 'BATAL', 'RETUR')`,
          [input.sender_phone.trim()]
        );
        if ((activeCodRes.rows[0]?.cnt || 0) >= MAX_ACTIVE_COD_PER_PHONE) {
          throw new ValidationError(
            `Maksimal ${MAX_ACTIVE_COD_PER_PHONE} pesanan COD aktif secara bersamaan untuk nomor HP pengirim ini. Selesaikan pengiriman COD sebelumnya atau gunakan pembayaran Online.`
          );
        }
      }

      // 2. Resolve origin hub & generate atomic sequential resi with Luhn check digit (WIB date)
      const originHubId = input.origin_hub_id || actor?.hub_id || rule.default_origin_hub_id;
      const hubRes = await client.query("SELECT id, code, name FROM hubs WHERE id = $1", [originHubId]);
      const hub = hubRes.rows[0] || { id: null, code: "GLOBAL", name: rule.origin_city };

      const today = new Date();
      const dateStr = ResiGenerator.toWibDateString(today);
      const cntRes = await client.query(
        `INSERT INTO resi_counters (hub_code, resi_date, last_seq)
         VALUES ($1, $2::date, 1)
         ON CONFLICT (hub_code, resi_date)
         DO UPDATE SET last_seq = resi_counters.last_seq + 1
         RETURNING last_seq`,
        ["GLOBAL", dateStr]
      );
      const resiCode = ResiGenerator.formatResi(today, cntRes.rows[0].last_seq, quote.service_code);
      const isOnlineOrder = input.channel === "ONLINE";
      const isAwaitingOnlinePay = isOnlineOrder && input.payment_status === "UNPAID";
      const initialStatus = isOnlineOrder ? "BOOKED" : "DITERIMA";
      const initialLocation = isOnlineOrder
        ? isAwaitingOnlinePay
          ? `Menunggu Pembayaran Online (${rule.origin_city})`
          : `Menunggu Penjemputan Kurir (${rule.origin_city})`
        : hub.name;
      const packageType = input.package_type || "Umum";

      // 3. Insert shipment + initial tracking_event + audit log in 1 transaction
      const shipRes = await client.query(
        `INSERT INTO shipments (
           code, current_status, current_location, updated_at,
           sender_name, sender_phone, sender_address, origin_city_id, origin_hub_id,
           origin_district_id, origin_village_id, origin_rt, origin_rw, origin_postal_code,
           receiver_name, receiver_phone, receiver_address, dest_city_id, dest_hub_id,
           dest_district_id, dest_village_id, dest_rt, dest_rw, dest_postal_code,
           service_code, package_type, weight_kg, length_cm, width_cm, height_cm, chargeable_weight_kg,
           declared_value, shipping_cost, insurance_cost, total_cost,
           payment_status, channel, created_by, version
         ) VALUES (
           $1, $2, $3, clock_timestamp(),
           $4, $5, $6, $7, $8,
           $9, $10, $11, $12, $13,
           $14, $15, $16, $17, $18,
           $19, $20, $21, $22, $23,
           $24, $25, $26, $27, $28, $29, $30,
           $31, $32, $33, $34,
           $35, $36, $37, 1
         )
         RETURNING code, current_status, current_location, service_code, package_type,
                   chargeable_weight_kg, shipping_cost, insurance_cost, total_cost,
                   payment_status, channel, version, updated_at`,
        [
          resiCode,
          initialStatus,
          initialLocation,
          input.sender_name.trim(),
          input.sender_phone.trim(),
          input.sender_address.trim(),
          input.origin_city_id,
          hub.id,
          input.origin_district_id ?? null,
          input.origin_village_id ?? null,
          input.origin_rt?.trim() || null,
          input.origin_rw?.trim() || null,
          input.origin_postal_code?.trim() || null,
          input.receiver_name.trim(),
          input.receiver_phone.trim(),
          input.receiver_address.trim(),
          input.dest_city_id,
          rule.dest_hub_id ?? null,
          input.dest_district_id ?? null,
          input.dest_village_id ?? null,
          input.dest_rt?.trim() || null,
          input.dest_rw?.trim() || null,
          input.dest_postal_code?.trim() || null,
          quote.service_code,
          packageType,
          quote.actual_weight_kg,
          input.length_cm || 0,
          input.width_cm || 0,
          input.height_cm || 0,
          quote.chargeable_weight_kg,
          input.declared_value || 0,
          quote.shipping_cost,
          quote.insurance_cost,
          quote.total_cost,
          input.payment_status,
          input.channel,
          actor?.id ?? null,
        ]
      );

      let assignedCourier = null;
      // Assign pickup courier immediately ONLY if order is COD or already PAID.
      // If UNPAID online order, wait until online payment succeeds before assigning courier.
      if (isOnlineOrder && !isAwaitingOnlinePay) {
        const c = await findBestRegionalCourier(client, {
          originCityId: input.origin_city_id,
          originHubId: hub.id,
          recommendedVehicle: quote.recommended_vehicle,
        });
        if (c) {
          await client.query(
            `INSERT INTO shipment_assignments (shipment_code, courier_id, hub_id, assigned_by, is_active)
             VALUES ($1, $2, $3, $4, TRUE)
             ON CONFLICT (shipment_code) WHERE is_active = true DO NOTHING`,
            [resiCode, c.id, hub.id, actor?.id ?? null]
          );
          assignedCourier = {
            id: c.id,
            full_name: c.full_name,
            employee_code: c.employee_code,
            phone: c.phone,
            vehicle_type: c.vehicle_type || "Kurir Lapangan",
          };
        }
      }

      const eventNotes = isOnlineOrder
        ? isAwaitingOnlinePay
          ? `Pesanan Online dibuat (${quote.service_name}) - Menunggu penyelesaian pembayaran online (batas waktu 15 menit) sebelum kurir ditugaskan`
          : assignedCourier
            ? `Pesanan Online COD dibuat - Kurir wilayah ${rule.origin_city} ditugaskan menjemput paket menuju ${hub.name}: ${assignedCourier.full_name} (${assignedCourier.employee_code})`
            : `Pesanan Online dibuat - Menunggu penugasan kurir wilayah ${rule.origin_city}`
        : `Pesanan diterima di ${hub.name} (${quote.service_name} ${quote.chargeable_weight_kg} kg)`;

      await client.query(
        `INSERT INTO tracking_events (shipment_code, status, location, actor_id, hub_id, notes)
         VALUES ($1, $2, $3, $4, $5, $6)`,
        [
          resiCode,
          initialStatus,
          initialLocation,
          actor?.id ?? null,
          hub.id,
          eventNotes,
        ]
      );

      await auditBus.publish(client, {
        actorId: actor?.id ?? null,
        action: "ORDER_CREATED",
        targetType: "shipment",
        targetId: resiCode,
        afterData: {
          status: initialStatus,
          total_cost: quote.total_cost,
          service: quote.service_code,
          assigned_courier_id: assignedCourier?.id || null,
          tariff_snapshot: {
            service_code: quote.service_code,
            base_price: quote.base_price,
            extra_kg_cost: quote.extra_kg_cost,
            distance_surcharge: quote.distance_surcharge,
            volumetric_divisor: Number(rule.volumetric_divisor),
            insurance_rate: Number(rule.insurance_rate),
            chargeable_weight_kg: quote.chargeable_weight_kg,
            estimated_distance_km: quote.estimated_distance_km,
            route_scope: quote.route_scope,
            shipping_cost: quote.shipping_cost,
            insurance_cost: quote.insurance_cost,
            total_cost: quote.total_cost,
            pricing_formula_note: quote.pricing_formula_note,
          },
        },
      });

      const responseBody = {
        shipment: shipRes.rows[0],
        quote,
        origin_city: rule.origin_city,
        dest_city: rule.dest_city,
        assigned_courier: assignedCourier,
      };
      await IdempotencyService.save(client, idempotencyKey, actor?.id, endpoint, reqHash, 201, responseBody);
      return responseBody;
    });
  }

  static async expireOverdueOnlineOrders(client = null, specificCode = null) {
    const run = async (db) => {
      const params = [];
      // 17 minutes server-side (15m UI countdown + 2m grace period for delayed payment webhooks)
      let extraWhere = `AND s.updated_at < clock_timestamp() - INTERVAL '17 minutes'`;
      if (specificCode) {
        params.push(String(specificCode).trim().toUpperCase());
        extraWhere = `AND s.code = $1 AND s.updated_at < clock_timestamp() - INTERVAL '15 minutes'`;
      }
      const dueRes = await db.query(
        `SELECT s.code, s.origin_hub_id
         FROM shipments s
         WHERE s.deleted_at IS NULL
           AND s.channel = 'ONLINE'
           AND s.current_status = 'BOOKED'
           AND s.payment_status = 'UNPAID'
           ${extraWhere}
         FOR UPDATE OF s SKIP LOCKED`,
        params
      );
      for (const row of dueRes.rows) {
        await db.query(
          `UPDATE shipments
           SET current_status = 'BATAL',
               current_location = 'Dibatalkan Otomatis (Batas Bayar 15 Menit Habis)',
               version = version + 1,
               updated_at = clock_timestamp()
           WHERE code = $1`,
          [row.code]
        );
        await db.query(
          `UPDATE shipment_assignments
           SET is_active = FALSE, unassigned_at = clock_timestamp()
           WHERE shipment_code = $1 AND is_active = TRUE`,
          [row.code]
        );
        await db.query(
          `INSERT INTO tracking_events (shipment_code, status, location, actor_id, hub_id, notes)
           VALUES ($1, 'BATAL', 'Sistem Pembayaran Otomatis', NULL, $2,
                   'Pesanan dibatalkan otomatis karena pembayaran online tidak diselesaikan dalam batas waktu 15 menit. Paket tidak dijadwalkan untuk penjemputan kurir.')`,
          [row.code, row.origin_hub_id]
        );
      }
      return dueRes.rows.map((r) => r.code);
    };

    if (client) return run(client);
    return withWriteTx(run);
  }

  static async simulateOnlinePayment(code, { method = "QRIS", bank = "QRIS" } = {}, actor = null) {
    return withWriteTx(async (client) => {
      await this.expireOverdueOnlineOrders(client);
      const shipRes = await client.query(
        `SELECT s.*, o.name AS origin_city, d.name AS dest_city,
                (s.channel = 'ONLINE' AND s.current_status = 'BOOKED' AND s.payment_status = 'UNPAID'
                 AND s.updated_at < clock_timestamp() - INTERVAL '17 minutes') AS is_expired
         FROM shipments s
         LEFT JOIN cities o ON o.id = s.origin_city_id
         LEFT JOIN cities d ON d.id = s.dest_city_id
         WHERE s.code = $1
         FOR UPDATE OF s`,
        [String(code || "").trim().toUpperCase()]
      );
      if (!shipRes.rows.length) {
        throw new NotFoundError("Nomor resi pengiriman tidak ditemukan.");
      }
      const ship = shipRes.rows[0];
      if (ship.current_status === "BATAL" || ship.is_expired) {
        if (ship.current_status !== "BATAL") {
          await this.expireOverdueOnlineOrders(client, ship.code);
        }
        throw new Error("Waktu pembayaran 15 menit telah habis. Pesanan ini telah dibatalkan otomatis.");
      }

      const cleanMethod = String(method || "QRIS").toUpperCase() === "VA" ? "VA" : "QRIS";
      const cleanBank = cleanMethod === "VA" ? String(bank || "BCA").toUpperCase() : "QRIS";
      const methodLabel = cleanMethod === "VA" ? `Virtual Account ${cleanBank}` : "QRIS LacakIn";
      const suffix = String(Date.now()).slice(-6);
      const paymentRef = `PAY-${cleanBank}-${suffix}`;

      const nextLocation =
        ship.current_status === "BOOKED"
          ? `Menunggu Penjemputan Kurir (${ship.origin_city || "Area Asal"})`
          : ship.current_location;

      // Atomic idempotent payment transition: only fires autoAssign & tracking event once
      const updRes = await client.query(
        `UPDATE shipments
         SET payment_status = 'PAID', current_location = $2, version = version + 1, updated_at = clock_timestamp()
         WHERE code = $1 AND payment_status = 'UNPAID'
         RETURNING code, current_status, current_location, service_code, package_type,
                   chargeable_weight_kg, shipping_cost, insurance_cost, total_cost,
                   payment_status, channel, version, updated_at`,
        [ship.code, nextLocation]
      );

      if (updRes.rowCount === 0) {
        // Already PAID (idempotent webhook retry) — return current state without duplicating events
        const curAssign = await client.query(
          `SELECT u.id, u.full_name, u.employee_code, u.phone, u.vehicle_type
           FROM shipment_assignments sa
           JOIN users u ON u.id = sa.courier_id
           WHERE sa.shipment_code = $1 AND sa.is_active = TRUE
           LIMIT 1`,
          [ship.code]
        );
        return {
          ok: true,
          idempotent: true,
          payment_ref: `PAY-IDEMPOTENT-${ship.code}`,
          method: cleanMethod,
          bank: cleanBank,
          shipment: {
            code: ship.code,
            current_status: ship.current_status,
            current_location: ship.current_location,
            service_code: ship.service_code,
            package_type: ship.package_type,
            chargeable_weight_kg: ship.chargeable_weight_kg,
            shipping_cost: ship.shipping_cost,
            insurance_cost: ship.insurance_cost,
            total_cost: ship.total_cost,
            payment_status: ship.payment_status,
            channel: ship.channel,
            version: ship.version,
            updated_at: ship.updated_at,
          },
          assigned_courier: curAssign.rows[0] || null,
        };
      }

      // Assign a pickup courier ONLY for ONLINE orders still awaiting pickup (BOOKED).
      // LOKET (drop-off di gerai) packages are already physically at the origin hub (DITERIMA)
      // and must NEVER be assigned to a pickup courier.
      let assignedCourier = null;
      const needsPickupCourier = ship.channel === "ONLINE" && ship.current_status === "BOOKED";
      if (needsPickupCourier) {
        const existingAssign = await client.query(
          `SELECT u.id, u.full_name, u.employee_code, u.phone, u.vehicle_type
           FROM shipment_assignments sa
           JOIN users u ON u.id = sa.courier_id
           WHERE sa.shipment_code = $1 AND sa.is_active = TRUE
           LIMIT 1`,
          [ship.code]
        );
        if (existingAssign.rows.length > 0) {
          assignedCourier = existingAssign.rows[0];
        } else {
          const recommendedVehicle = recommendVehicle({
            chargeableWeightKg: ship.chargeable_weight_kg,
            lengthCm: ship.length_cm,
            widthCm: ship.width_cm,
            heightCm: ship.height_cm,
            serviceCode: ship.service_code,
            packageType: ship.package_type,
          });
          const c = await findBestRegionalCourier(client, {
            originCityId: ship.origin_city_id,
            originHubId: ship.origin_hub_id,
            recommendedVehicle,
          });
          if (c) {
            await client.query(
              `INSERT INTO shipment_assignments (shipment_code, courier_id, hub_id, assigned_by, is_active)
               VALUES ($1, $2, $3, $4, TRUE)
               ON CONFLICT (shipment_code) WHERE is_active = true DO NOTHING`,
              [ship.code, c.id, ship.origin_hub_id, actor?.id ?? null]
            );
            assignedCourier = {
              id: c.id,
              full_name: c.full_name,
              employee_code: c.employee_code,
              phone: c.phone,
              vehicle_type: c.vehicle_type || "Kurir Lapangan",
            };
          }
        }
      }

      const payNotes =
        ship.channel === "LOKET"
          ? `Pembayaran di Loket Lunas via ${methodLabel} (Ref: ${paymentRef}) - Paket sudah berada di gerai asal dan siap diproses Operator Hub.`
          : `Pembayaran Online Lunas via ${methodLabel} (Ref: ${paymentRef})${
              assignedCourier
                ? ` - Kurir wilayah ${ship.origin_city || "asal"} ditugaskan menjemput paket menuju gerai asal: ${assignedCourier.full_name} (${assignedCourier.employee_code})`
                : ""
            }`;

      await client.query(
        `INSERT INTO tracking_events (shipment_code, status, location, actor_id, hub_id, notes)
         VALUES ($1, $2, $3, $4, $5, $6)`,
        [
          ship.code,
          ship.current_status,
          nextLocation,
          actor?.id ?? null,
          ship.origin_hub_id,
          payNotes,
        ]
      );

      await auditBus.publish(client, {
        actorId: actor?.id ?? null,
        action: "ONLINE_PAYMENT_SIMULATED",
        targetType: "shipment",
        targetId: ship.code,
        afterData: { payment_status: "PAID", payment_method: methodLabel, payment_ref: paymentRef },
      });

      return {
        shipment: updRes.rows[0],
        payment_ref: paymentRef,
        payment_method: methodLabel,
        assigned_courier: assignedCourier,
      };
    });
  }
}
