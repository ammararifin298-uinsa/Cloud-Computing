import crypto from "node:crypto";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { sha256Hex } from "../core/security.js";
import { withWriteTx } from "../infra/db.js";
import { getStorage } from "../infra/storage.js";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const SEED_DIR = path.resolve(__dirname, "../../assets/seed");

function loadAsset(filename) {
  const full = path.join(SEED_DIR, filename);
  const buf = fs.readFileSync(full);
  return { buf, hash: sha256Hex(buf), size: buf.length };
}

function pickProofAssetByStatus(status, assets) {
  switch (String(status || "").toUpperCase()) {
    case "BOOKED":
    case "DIPICKUP":
      return assets.pickup;
    case "DITERIMA":
    case "DISIMPAN":
      return assets.warehouse;
    case "DALAM_PERJALANAN":
    case "DIKIRIM":
      return assets.transit;
    case "SELESAI":
    case "GAGAL_KIRIM":
    case "RETUR":
    default:
      return assets.delivered;
  }
}

async function run() {
  const storage = getStorage();
  const assets = {
    pickup: loadAsset("proof-pickup.jpg"),
    warehouse: loadAsset("proof-warehouse.jpg"),
    transit: loadAsset("proof-transit.jpg"),
    delivered: loadAsset("proof-delivered.jpg"),
    avatar: loadAsset("courier-avatar.jpg"),
    doc: loadAsset("doc-dummy-card.jpg"),
    bankBook: loadAsset("doc-bank-book.jpg"),
  };

  let proofsSeeded = 0;
  let userDocsSeeded = 0;

  // 1. Replace any legacy geometric seed-proof-*.png rows so every status event gets a realistic JPEG
  await withWriteTx(async (client) => {
    await client.query(
      `DELETE FROM proofs WHERE object_key LIKE 'seed-proof-%.png'`
    );
  });

  // 2. Seed a status-appropriate proof photo for EVERY tracking event (excluding BATAL) lacking a proof
  const eventsWithoutProof = await withWriteTx(async (client) => {
    const res = await client.query(
      `SELECT te.id AS event_id, te.shipment_code, te.status, te.actor_id,
              s.created_by,
              (SELECT sa.courier_id FROM shipment_assignments sa
               WHERE sa.shipment_code = te.shipment_code AND sa.is_active = TRUE
               LIMIT 1) AS courier_id
       FROM tracking_events te
       JOIN shipments s ON s.code = te.shipment_code
       WHERE s.deleted_at IS NULL
         AND te.status <> 'BATAL'
         AND NOT EXISTS (
           SELECT 1 FROM proofs p
           WHERE p.event_id = te.id AND p.deleted_at IS NULL
         )
       ORDER BY te.recorded_at DESC, te.id DESC
       LIMIT 300`
    );
    return res.rows;
  });

  // Upload each status asset once per status type? No, MediaService stores per-proof object_key so deletes never affect other events.
  for (const ev of eventsWithoutProof) {
    const asset = pickProofAssetByStatus(ev.status, assets);
    const objectKey = `seed-proof-${ev.shipment_code}-${ev.event_id}-${crypto.randomBytes(2).toString("hex")}.jpg`;
    await storage.put(objectKey, asset.buf, "image/jpeg");

    await withWriteTx(async (client) => {
      await client.query(
        `INSERT INTO proofs (shipment_code, event_id, object_key, sha256, mime_type, size_bytes, uploaded_by)
         VALUES ($1, $2, $3, $4, 'image/jpeg', $5, $6)`,
        [
          ev.shipment_code,
          ev.event_id,
          objectKey,
          asset.hash,
          asset.size,
          ev.actor_id || ev.courier_id || ev.created_by || null,
        ]
      );
      await client.query(
        `UPDATE tracking_events SET proof_status = 'VERIFIED' WHERE id = $1`,
        [ev.event_id]
      );
    });
    proofsSeeded += 1;
  }

  let userAddressesSeeded = 0;

  // 3. Complete structured domicile addresses for users missing district/village/street/RT/RW/postal_code
  await withWriteTx(async (client) => {
    const missingAddrUsers = await client.query(
      `SELECT id, city_id, address_domicile, district_id, village_id, street_address, rt, rw, postal_code
       FROM users
       WHERE district_id IS NULL OR village_id IS NULL OR street_address IS NULL OR rt IS NULL OR rw IS NULL OR postal_code IS NULL`
    );
    for (const u of missingAddrUsers.rows) {
      const targetCityId = u.city_id || 1;
      const dRes = await client.query(
        `SELECT d.id AS district_id, v.id AS village_id, v.postal_code
         FROM districts d
         JOIN villages v ON v.district_id = d.id
         WHERE d.city_id = $1
         ORDER BY d.id ASC, v.id ASC
         LIMIT 1`,
        [targetCityId]
      );
      const loc = dRes.rows[0];
      if (!loc) continue;
      await client.query(
        `UPDATE users
         SET city_id = COALESCE(city_id, $1),
             district_id = COALESCE(district_id, $2),
             village_id = COALESCE(village_id, $3),
             street_address = COALESCE(street_address, $4),
             rt = COALESCE(rt, '003'),
             rw = COALESCE(rw, '005'),
             postal_code = COALESCE(postal_code, $5)
         WHERE id = $6`,
        [
          targetCityId,
          loc.district_id,
          loc.village_id,
          u.address_domicile || "Jl. Ahmad Yani No. 18, Jawa Timur",
          loc.postal_code || "60231",
          u.id,
        ]
      );
      userAddressesSeeded += 1;
    }
  });

  // 4. Seed or upgrade courier & employee avatars + dummy registration & HR documents
  const usersToSeed = await withWriteTx(async (client) => {
    const res = await client.query(
      `SELECT id, employee_code, role, avatar_url,
              doc_ktp_url, doc_sim_url, doc_stnk_url, doc_selfie_url,
              doc_ijazah_url, doc_skck_url, doc_contract_url, doc_bank_book_url
       FROM users
       WHERE avatar_url IS NULL
          OR avatar_url LIKE '/uploads/seed-avatars/%.png'
          OR doc_ktp_url IS NULL
          OR doc_ijazah_url IS NULL
          OR doc_skck_url IS NULL
          OR doc_contract_url IS NULL
          OR doc_bank_book_url IS NULL
          OR doc_bank_book_url LIKE '/uploads/seed-docs/%-bank-book.jpg'
          OR (role = 'kurir' AND (
            doc_ktp_url LIKE '/uploads/seed-docs/%.png'
            OR doc_sim_url IS NULL OR doc_sim_url LIKE '/uploads/seed-docs/%.png'
            OR doc_stnk_url IS NULL OR doc_stnk_url LIKE '/uploads/seed-docs/%.png'
            OR doc_selfie_url IS NULL OR doc_selfie_url LIKE '/uploads/seed-docs/%.png'
          ))
       ORDER BY id ASC`
    );
    return res.rows;
  });

  for (const u of usersToSeed) {
    const updates = {};
    if (!u.avatar_url || u.avatar_url.endsWith(".png")) {
      const key = `seed-avatars/${u.employee_code}-avatar.jpg`;
      await storage.put(key, assets.avatar.buf, "image/jpeg");
      updates.avatar_url = `/uploads/${key}`;
    }
    if (!u.doc_ktp_url || u.doc_ktp_url.endsWith(".png")) {
      const key = `seed-docs/${u.employee_code}-ktp.jpg`;
      await storage.put(key, assets.doc.buf, "image/jpeg");
      updates.doc_ktp_url = `/uploads/${key}`;
    }
    if (!u.doc_ijazah_url) {
      const key = `seed-docs/${u.employee_code}-ijazah.jpg`;
      await storage.put(key, assets.doc.buf, "image/jpeg");
      updates.doc_ijazah_url = `/uploads/${key}`;
    }
    if (!u.doc_skck_url) {
      const key = `seed-docs/${u.employee_code}-skck.jpg`;
      await storage.put(key, assets.doc.buf, "image/jpeg");
      updates.doc_skck_url = `/uploads/${key}`;
    }
    if (!u.doc_contract_url) {
      const key = `seed-docs/${u.employee_code}-contract.jpg`;
      await storage.put(key, assets.doc.buf, "image/jpeg");
      updates.doc_contract_url = `/uploads/${key}`;
    }
    if (!u.doc_bank_book_url || u.doc_bank_book_url.endsWith("-bank-book.jpg")) {
      const key = `seed-docs/${u.employee_code}-bank-book.jpg`;
      await storage.put(key, assets.bankBook.buf, "image/jpeg");
      if (!u.doc_bank_book_url) updates.doc_bank_book_url = `/uploads/${key}`;
    }
    if (u.role === "kurir") {
      if (!u.doc_sim_url || u.doc_sim_url.endsWith(".png")) {
        const key = `seed-docs/${u.employee_code}-sim.jpg`;
        await storage.put(key, assets.doc.buf, "image/jpeg");
        updates.doc_sim_url = `/uploads/${key}`;
      }
      if (!u.doc_stnk_url || u.doc_stnk_url.endsWith(".png")) {
        const key = `seed-docs/${u.employee_code}-stnk.jpg`;
        await storage.put(key, assets.doc.buf, "image/jpeg");
        updates.doc_stnk_url = `/uploads/${key}`;
      }
      if (!u.doc_selfie_url || u.doc_selfie_url.endsWith(".png")) {
        const key = `seed-docs/${u.employee_code}-selfie.jpg`;
        await storage.put(key, assets.avatar.buf, "image/jpeg");
        updates.doc_selfie_url = `/uploads/${key}`;
      }
    }

    const keys = Object.keys(updates);
    if (keys.length) {
      await withWriteTx(async (client) => {
        const setSql = keys.map((k, idx) => `${k} = $${idx + 1}`).join(", ");
        await client.query(`UPDATE users SET ${setSql} WHERE id = $${keys.length + 1}`, [
          ...keys.map((k) => updates[k]),
          u.id,
        ]);
      });
      userDocsSeeded += 1;
    }
  }

  console.log(
    JSON.stringify({
      status: "ok",
      proofs_seeded: proofsSeeded,
      user_addresses_seeded: userAddressesSeeded,
      users_media_seeded: userDocsSeeded,
      storage_backend: storage.name,
    })
  );
  process.exit(0);
}

run().catch((err) => {
  console.error("Failed to seed dummy media:", err);
  process.exit(1);
});
