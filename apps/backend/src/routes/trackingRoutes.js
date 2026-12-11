import { Router } from "express";
import { z } from "zod";
import { Permission, optionalAuth, requireRoles } from "../core/authMiddleware.js";
import { ShipmentStatus } from "../domain/shipmentState.js";
import { OrderService } from "../services/orderService.js";
import { ReportExportService } from "../services/reportExportService.js";
import { TrackingService } from "../services/trackingService.js";

const quoteSchema = z.object({
  origin_city_id: z.coerce.number().int().positive(),
  dest_city_id: z.coerce.number().int().positive(),
  origin_district_id: z.coerce.number().int().positive().optional().nullable(),
  dest_district_id: z.coerce.number().int().positive().optional().nullable(),
  service_code: z.string().trim().max(10).optional(),
  package_type: z.enum(["Umum", "Dokumen", "Elektronik", "Pakaian", "Makanan", "Pecah Belah"]).default("Umum"),
  weight_kg: z.coerce.number().positive().max(500),
  length_cm: z.coerce.number().min(0).max(500).default(0),
  width_cm: z.coerce.number().min(0).max(500).default(0),
  height_cm: z.coerce.number().min(0).max(500).default(0),
  declared_value: z.coerce.number().int().min(0).max(500_000_000).default(0),
  use_insurance: z.boolean().default(false),
});

const PHONE_REGEX = /^(\+62|62|0)8\d{7,12}$/;

const orderSchema = z.object({
  sender_name: z.string().trim().min(2, "Nama pengirim minimal 2 karakter").max(100),
  sender_phone: z.string().trim().regex(PHONE_REGEX, "Nomor HP pengirim tidak valid. Gunakan awalan 08, 628, atau +628 (contoh: 081234567890)."),
  sender_address: z.string().trim().min(5, "Alamat pengirim minimal 5 karakter").max(250),
  origin_city_id: z.coerce.number().int().positive(),
  origin_hub_id: z.coerce.number().int().positive().optional().nullable(),
  origin_district_id: z.coerce.number().int().positive().optional().nullable(),
  origin_village_id: z.coerce.number().int().positive().optional().nullable(),
  origin_rt: z.string().trim().max(5).optional().nullable(),
  origin_rw: z.string().trim().max(5).optional().nullable(),
  origin_postal_code: z.string().trim().max(10).optional().nullable(),

  receiver_name: z.string().trim().min(2, "Nama penerima minimal 2 karakter").max(100),
  receiver_phone: z.string().trim().regex(PHONE_REGEX, "Nomor HP penerima tidak valid. Gunakan awalan 08, 628, atau +628 (contoh: 081234567890)."),
  receiver_address: z.string().trim().min(5, "Alamat penerima minimal 5 karakter").max(250),
  dest_city_id: z.coerce.number().int().positive(),
  dest_district_id: z.coerce.number().int().positive().optional().nullable(),
  dest_village_id: z.coerce.number().int().positive().optional().nullable(),
  dest_rt: z.string().trim().max(5).optional().nullable(),
  dest_rw: z.string().trim().max(5).optional().nullable(),
  dest_postal_code: z.string().trim().max(10).optional().nullable(),

  service_code: z.string().trim().min(2).max(10),
  package_type: z.enum(["Umum", "Dokumen", "Elektronik", "Pakaian", "Makanan", "Pecah Belah"]).default("Umum"),
  weight_kg: z.coerce.number().positive().max(500),
  length_cm: z.coerce.number().min(0).max(500).default(0),
  width_cm: z.coerce.number().min(0).max(500).default(0),
  height_cm: z.coerce.number().min(0).max(500).default(0),
  declared_value: z.coerce.number().int().min(0).max(500_000_000).default(0),
  use_insurance: z.boolean().default(false),
  payment_status: z.enum(["UNPAID", "PAID", "COD"]).default("PAID"),
  channel: z.enum(["ONLINE", "LOKET", "API"]).default("LOKET"),
});

const eventSchema = z.object({
  shipment_code: z.string().trim().regex(/^[A-Za-z0-9_-]{3,50}$/, "Format kode resi tidak valid"),
  status: z.enum(Object.values(ShipmentStatus)),
  location: z.string().trim().min(2).max(120),
  hub_id: z.coerce.number().int().positive().optional().nullable(),
  expected_version: z.coerce.number().int().positive().optional(),
  notes: z.string().trim().max(300).optional().nullable(),
  proof_object_key: z.string().trim().min(3).max(160).optional().nullable(),
});

export function createTrackingRouter() {
  const router = Router();

  // Public cluster & sharding live telemetry (for side-by-side Design vs Implementation verification)
  router.get("/api/cluster-info", async (req, res, next) => {
    try {
      const { withWriteTx } = await import("../infra/db.js");
      const { redisPing } = await import("../infra/redis.js");
      const { config } = await import("../core/config.js");
      const lookupCode = req.query.code ? String(req.query.code).trim().toUpperCase() : null;

      const [dbInfo, redisOk] = await Promise.all([
        withWriteTx(async (client) => {
          const rec = await client.query("SELECT pg_is_in_recovery() AS r");
          const syncCfg = await client.query(
            "SELECT current_setting('synchronous_commit') AS sc, current_setting('synchronous_standby_names') AS ssn"
          );
          const rep = await client.query(
            `SELECT application_name, COALESCE(client_addr::text, 'internal-docker') AS client_addr,
                    state, sync_state, sent_lsn::text AS sent_lsn, flush_lsn::text AS flush_lsn
             FROM pg_stat_replication
             ORDER BY sync_state DESC, application_name ASC`
          );

          let shardList = [];
          let totalShardedShipments = 0;
          let totalShardedEvents = 0;
          let shardLookup = null;
          try {
            // Dynamically discover all active HASH partitions (supports 2..5+ shards after expand-shards.ps1!)
            const partsRes = await client.query(
              `SELECT c.relname AS part_name
               FROM pg_inherits i
               JOIN pg_class p ON p.oid = i.inhparent
               JOIN pg_class c ON c.oid = i.inhrelid
               WHERE p.relname = 'sharded_shipments'
               ORDER BY c.relname ASC`
            );
            const modulus = partsRes.rows.length;
            for (const row of partsRes.rows) {
              const partName = row.part_name; // e.g. sharded_shipments_p0
              const match = partName.match(/_p(\d+)$/);
              if (!match) continue;
              const rem = Number(match[1]);
              const shardNum = rem + 1;
              const evPartName = `sharded_tracking_events_p${rem}`;

              const cntRes = await client.query(
                `SELECT
                   (SELECT count(*)::int FROM sharded_shipments WHERE tableoid::regclass::text = $1) AS shipments,
                   (SELECT count(*)::int FROM sharded_tracking_events WHERE tableoid::regclass::text = $2) AS events,
                   (SELECT COALESCE(json_agg(code), '[]'::json) FROM (SELECT code FROM sharded_shipments WHERE tableoid::regclass::text = $1 ORDER BY created_at DESC LIMIT 4) t) AS samples`,
                [partName, evPartName]
              );
              const s = cntRes.rows[0];
              totalShardedShipments += s.shipments;
              totalShardedEvents += s.events;
              shardList.push({
                id: shardNum,
                container: `lacakin-${process.env.SERVER_ID || "srv1"}-07-db-shard-${shardNum}`,
                rule: `MODULUS ${modulus}, REMAINDER ${rem}`,
                shipments: s.shipments,
                events: s.events,
                samples: s.samples || [],
              });
            }

            if (lookupCode && modulus > 0) {
              const lk = await client.query(
                `SELECT tableoid::regclass::text AS partition_table, code, service_code, current_status, total_cost
                 FROM sharded_shipments
                 WHERE code = $1
                 LIMIT 1`,
                [lookupCode]
              );
              if (lk.rows[0]) {
                const row = lk.rows[0];
                const m = row.partition_table.match(/_p(\d+)$/);
                const rem = m ? Number(m[1]) : 0;
                const shardNum = rem + 1;
                shardLookup = {
                  found: true,
                  code: row.code,
                  service_code: row.service_code,
                  current_status: row.current_status,
                  total_cost: row.total_cost,
                  partition_table: row.partition_table,
                  physical_container: `lacakin-${process.env.SERVER_ID || "srv1"}-07-db-shard-${shardNum}`,
                  hash_rule: `MODULUS ${modulus}, REMAINDER ${rem}`,
                };
              } else {
                shardLookup = { found: false, code: lookupCode };
              }
            }
          } catch {
            /* shards warming up */
          }

          return {
            isRecovery: rec.rows[0].r,
            sc: syncCfg.rows[0].sc,
            ssn: syncCfg.rows[0].ssn,
            standbys: rep.rows,
            shardList,
            totalShardedShipments,
            totalShardedEvents,
            shardLookup,
          };
        }),
        redisPing().catch(() => false),
      ]);

      const hasSync = dbInfo.standbys.some((s) => s.sync_state === "sync" || s.sync_state === "quorum");
      res.json({
        timestamp: new Date().toISOString(),
        served_by_node: `${process.env.SERVER_ID || "srv1"}-tracking-${String(config.nodeName).slice(0, 6)}`,
        redis: {
          status: redisOk ? "ONLINE" : "FALLBACK_PG",
          mode: "Volatile RAM-only (64 MB allkeys-lru, Fail-Open, Non-Financial)",
        },
        replication: {
          role: dbInfo.isRecovery ? "PROMOTED_STANDBY" : "PRIMARY_RW",
          synchronous_commit: dbInfo.sc,
          synchronous_standby_names: dbInfo.ssn,
          rpo_zero: dbInfo.sc === "on" && Boolean(dbInfo.ssn) && hasSync,
          standby_count: dbInfo.standbys.length,
          standbys: dbInfo.standbys,
        },
        sharding: dbInfo.shardList.length > 0
          ? {
              enabled: true,
              active_shards: dbInfo.shardList.length,
              max_shards: 5,
              engine: `PostgreSQL 16 Declarative PARTITION BY HASH(code) (MODULUS ${dbInfo.shardList.length} Dinamis) + postgres_fdw`,
              total_shipments: dbInfo.totalShardedShipments,
              total_events: dbInfo.totalShardedEvents,
              shards: dbInfo.shardList,
              lookup: dbInfo.shardLookup,
            }
          : { enabled: false, active_shards: 0, max_shards: 5, shards: [], lookup: null },
      });
    } catch (err) {
      next(err);
    }
  });

  // Public reference data (cities, hubs, services) & tariff calculator
  router.get("/api/reference", async (_req, res, next) => {
    try {
      res.json(await OrderService.getReferenceData());
    } catch (err) {
      next(err);
    }
  });

  router.get("/api/reference/districts", async (req, res, next) => {
    try {
      const cityId = Number(req.query.city_id);
      if (!Number.isInteger(cityId) || cityId <= 0) {
        return res.status(400).json({ message: "Parameter city_id tidak valid" });
      }
      res.json(await OrderService.getDistricts(cityId));
    } catch (err) {
      next(err);
    }
  });

  router.get("/api/reference/villages", async (req, res, next) => {
    try {
      const districtId = Number(req.query.district_id);
      if (!Number.isInteger(districtId) || districtId <= 0) {
        return res.status(400).json({ message: "Parameter district_id tidak valid" });
      }
      res.json(await OrderService.getVillages(districtId));
    } catch (err) {
      next(err);
    }
  });

  router.get("/api/reference/vehicles", async (req, res, next) => {
    try {
      const type = req.query.type ? String(req.query.type).trim() : null;
      res.json(await OrderService.getVehicleModels(type));
    } catch (err) {
      next(err);
    }
  });

  router.post("/api/tariffs/quote", async (req, res, next) => {
    try {
      const body = quoteSchema.parse(req.body);
      res.json(await OrderService.quoteTariff(body));
    } catch (err) {
      next(err);
    }
  });

  // Public online order booking (no auth required, strictly ONLINE + UNPAID/COD -> status BOOKED)
  router.post("/api/orders/public", async (req, res, next) => {
    try {
      const body = orderSchema.parse({
        ...req.body,
        channel: "ONLINE",
        payment_status: req.body?.payment_status === "COD" ? "COD" : "UNPAID",
      });
      const idemKey = req.headers["idempotency-key"] || null;
      const out = await OrderService.createOrder(body, null, idemKey);
      res.status(201).json(out);
    } catch (err) {
      next(err);
    }
  });

  // Dummy Payment Gateway Simulation (QRIS / Virtual Account -> marks shipment PAID)
  router.post("/api/orders/:code/pay-simulate", async (req, res, next) => {
    try {
      const out = await OrderService.simulateOnlinePayment(
        req.params.code,
        {
          method: req.body?.method,
          bank: req.body?.bank,
        },
        req.user || null
      );
      res.json(out);
    } catch (err) {
      next(err);
    }
  });

  // Cancel unpaid online order when 15-minute payment countdown expires
  router.post("/api/orders/:code/expire", async (req, res, next) => {
    try {
      const expiredCodes = await OrderService.expireOverdueOnlineOrders(null, req.params.code);
      res.json({ expired: expiredCodes.length > 0, code: req.params.code });
    } catch (err) {
      next(err);
    }
  });

  // Order intake (auth required, idempotent)
  router.post("/api/orders", ...requireRoles(Permission.WRITE_ORDER), async (req, res, next) => {
    try {
      const body = orderSchema.parse(req.body);
      const idemKey = req.headers["idempotency-key"] || null;
      const out = await OrderService.createOrder(body, req.user, idemKey);
      res.status(201).json(out);
    } catch (err) {
      next(err);
    }
  });

  // Courier pickup rejection & escalation to Hub (e.g., weight/size mismatch for motorcycle)
  router.post("/api/shipments/:code/reject-pickup", ...requireRoles(Permission.WRITE_EVENT), async (req, res, next) => {
    try {
      const out = await TrackingService.rejectPickup(
        req.params.code,
        {
          reason: req.body?.reason,
          notes: req.body?.notes || null,
          proof_object_key: req.body?.proof_object_key || null,
        },
        req.user
      );
      res.json(out);
    } catch (err) {
      next(err);
    }
  });

  // Checkpoint status update (auth required, state machine + row lock + idempotent)
  router.post("/api/events", ...requireRoles(Permission.WRITE_EVENT), async (req, res, next) => {
    try {
      const body = eventSchema.parse(req.body);
      const idemKey = req.headers["idempotency-key"] || null;
      const out = await TrackingService.addEvent(body, req.user, idemKey);
      res.status(201).json(out);
    } catch (err) {
      next(err);
    }
  });

  // Internal shipments list with keyset pagination (auth required — no public enumeration!)
  router.get("/api/shipments", ...requireRoles(Permission.VIEW_INTERNAL_LIST), async (req, res, next) => {
    try {
      const out = await TrackingService.listShipments(
        {
          limit: req.query.limit,
          status: req.query.status || null,
          q: req.query.q || null,
          courierId: req.query.courier_id || null,
          hubId: req.query.hub_id || null,
          scope: req.query.scope || null,
          cursorUpdatedAt: req.query.cursor_updated_at || null,
          cursorCode: req.query.cursor_code || null,
        },
        req.user
      );
      res.setHeader("X-Total-Count", String(out.total_count));
      res.json(out);
    } catch (err) {
      next(err);
    }
  });

  // Production server-side CSV export (all matching rows, RBAC + actor scope)
  router.get("/api/shipments/export.csv", ...requireRoles(Permission.VIEW_INTERNAL_LIST), async (req, res, next) => {
    try {
      const csv = await ReportExportService.exportShipmentsCsv(
        {
          status: req.query.status || null,
          serviceCode: req.query.service_code || null,
          q: req.query.q || null,
          courierId: req.query.courier_id || null,
          hubId: req.query.hub_id || null,
          scope: req.query.scope || null,
        },
        req.user
      );
      const stamp = new Date().toISOString().slice(0, 10);
      res.setHeader("Content-Type", "text/csv; charset=utf-8");
      res.setHeader("Content-Disposition", `attachment; filename="lacakin-daftar-pengiriman-${stamp}.csv"`);
      res.send(csv);
    } catch (err) {
      next(err);
    }
  });

  // Active couriers list for assignment modal & filters
  router.get("/api/couriers", ...requireRoles(Permission.ASSIGN_SHIPMENT), async (req, res, next) => {
    try {
      res.json(await TrackingService.listCouriers(req.user));
    } catch (err) {
      next(err);
    }
  });

  // Assign / unassign courier to shipment
  router.post("/api/shipments/:code/assign", ...requireRoles(Permission.ASSIGN_SHIPMENT), async (req, res, next) => {
    try {
      const schema = z.object({
        courier_id: z.coerce.number().int().positive().nullable().optional(),
        hub_id: z.coerce.number().int().positive().nullable().optional(),
      });
      const body = schema.parse(req.body || {});
      res.json(await TrackingService.assignCourier(req.params.code, body, req.user));
    } catch (err) {
      next(err);
    }
  });

  // Brute-force protection for public phone_last4 verification (max 5 failed tries per IP+resi per 15m)
  const verifyFailMap = new Map();
  const VERIFY_WINDOW_MS = 15 * 60 * 1000;
  const VERIFY_MAX_FAILS = 5;

  // Public single-resi tracking (zero PII via public_tracking_view, requires phone_last4 for unauthenticated users)
  router.get("/api/shipments/:code/events", optionalAuth, async (req, res, next) => {
    try {
      const code = String(req.params.code || "").trim().toUpperCase();
      const phoneLast4 = req.query.phone_last4 ? String(req.query.phone_last4).trim() : null;
      const key = `${req.ip || "unknown"}:${code}`;

      if (!req.user && phoneLast4) {
        const now = Date.now();
        const entry = verifyFailMap.get(key);
        if (entry && entry.resetAt > now && entry.count >= VERIFY_MAX_FAILS) {
          return res.status(429).json({
            error: "Terlalu banyak percobaan verifikasi gagal. Silakan coba lagi dalam 15 menit.",
          });
        }
      }

      try {
        const result = await TrackingService.getPublicTracking(code, req.user, phoneLast4);
        if (!req.user && phoneLast4) verifyFailMap.delete(key);
        res.json(result);
      } catch (err) {
        if (!req.user && phoneLast4 && err?.statusCode === 422) {
          const now = Date.now();
          const prev = verifyFailMap.get(key);
          const next = !prev || prev.resetAt <= now
            ? { count: 1, resetAt: now + VERIFY_WINDOW_MS }
            : { count: prev.count + 1, resetAt: prev.resetAt };
          verifyFailMap.set(key, next);
        }
        throw err;
      }
    } catch (err) {
      next(err);
    }
  });

  // Soft delete shipment (admin / superadmin only)
  router.delete("/api/shipments/:code", ...requireRoles(Permission.DELETE_SHIPMENT), async (req, res, next) => {
    try {
      res.json(await TrackingService.softDeleteShipment(req.params.code, req.user));
    } catch (err) {
      next(err);
    }
  });

  // Dashboard aggregates (auth required, cached 3s per role/hub/courier scope on read replica)
  router.get("/api/dashboard", ...requireRoles(Permission.VIEW_INTERNAL_LIST), async (req, res, next) => {
    try {
      res.json(await TrackingService.getDashboard(req.user));
    } catch (err) {
      next(err);
    }
  });

  // Role-aware aggregate reports
  router.get("/api/reports/summary", ...requireRoles(Permission.VIEW_INTERNAL_LIST), async (req, res, next) => {
    try {
      const { date_from, date_to } = req.query;
      res.json(await TrackingService.getRoleReport(req.user, { date_from, date_to }));
    } catch (err) {
      next(err);
    }
  });

  // Production server-side PDF report via pdfkit (lightweight, role-aware)
  router.get("/api/reports/export.pdf", ...requireRoles(Permission.VIEW_INTERNAL_LIST), async (req, res, next) => {
    try {
      const { date_from, date_to } = req.query;
      const reportData = await TrackingService.getRoleReport(req.user, { date_from, date_to });
      const pdfBuf = await ReportExportService.buildRoleReportPdfBuffer(reportData, req.user);
      const stamp = new Date().toISOString().slice(0, 10);
      res.setHeader("Content-Type", "application/pdf");
      res.setHeader("Content-Disposition", `attachment; filename="laporan-${req.user.role}-lacakin-${stamp}.pdf"`);
      res.send(pdfBuf);
    } catch (err) {
      next(err);
    }
  });

  return router;
}
