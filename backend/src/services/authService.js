import fs from "node:fs/promises";
import path from "node:path";
import crypto from "node:crypto";
import { config } from "../core/config.js";
import { ROLE_PREFIX, ROLE_SEQUENCE } from "../core/authMiddleware.js";
import {
  DUMMY_PASSWORD_HASH,
  createJwt,
  hashPassword,
  maskNik,
  validateMediaMagicBytes,
  verifyPassword,
} from "../core/security.js";
import { ConflictError, DomainError, ForbiddenError, NotFoundError } from "../domain/errors.js";
import { auditBus } from "../domain/eventBus.js";
import { isFeatureEnabled, withReadClient, withWriteTx } from "../infra/db.js";
import { redisDel } from "../infra/redis.js";
import { getStorage } from "../infra/storage.js";

function toSafeUser(row, includeFullPii = false, restrictFinancialPii = false) {
  return {
    id: row.id,
    employee_code: row.employee_code,
    username: row.username,
    full_name: row.full_name,
    nik_masked: includeFullPii ? row.nik : maskNik(row.nik),
    phone: row.phone,
    email: row.email,
    station: row.station,
    hub_id: row.hub_id ?? null,
    hub_code: row.hub_code || null,
    hub_name: row.hub_name || null,
    city_name: row.city_name || null,
    district_name: row.district_name || null,
    village_name: row.village_name || null,
    rt: row.rt || null,
    rw: row.rw || null,
    postal_code: row.postal_code || null,
    vehicle_type: row.vehicle_type || null,
    vehicle_brand: row.vehicle_brand || null,
    vehicle_model: row.vehicle_model || null,
    vehicle_year: row.vehicle_year ?? null,
    license_plate: row.license_plate || null,
    sim_number: row.sim_number || null,
    doc_ktp_url: row.doc_ktp_url || null,
    doc_sim_url: row.doc_sim_url || null,
    doc_stnk_url: row.doc_stnk_url || null,
    doc_selfie_url: row.doc_selfie_url || null,
    doc_ijazah_url: restrictFinancialPii ? null : row.doc_ijazah_url || null,
    doc_skck_url: restrictFinancialPii ? null : row.doc_skck_url || null,
    doc_contract_url: restrictFinancialPii ? null : row.doc_contract_url || null,
    doc_bank_book_url: restrictFinancialPii ? null : row.doc_bank_book_url || null,
    birth_place: restrictFinancialPii ? null : row.birth_place || null,
    birth_date: restrictFinancialPii ? null : row.birth_date || null,
    gender: row.gender || null,
    address_domicile: restrictFinancialPii ? null : row.address_domicile || null,
    department: row.department || null,
    job_title: row.job_title || null,
    employment_status: row.employment_status || "PKWTT",
    join_date: row.join_date || null,
    contract_end_date: restrictFinancialPii ? null : row.contract_end_date || null,
    education_last: restrictFinancialPii ? null : row.education_last || null,
    emergency_contact_name: restrictFinancialPii ? null : row.emergency_contact_name || null,
    emergency_contact_relation: restrictFinancialPii ? null : row.emergency_contact_relation || null,
    emergency_contact_phone: restrictFinancialPii ? null : row.emergency_contact_phone || null,
    npwp_masked: restrictFinancialPii ? null : includeFullPii ? row.npwp || null : maskNik(row.npwp),
    bpjs_kes: restrictFinancialPii ? null : row.bpjs_kes || null,
    bpjs_tk: restrictFinancialPii ? null : row.bpjs_tk || null,
    bank_name: restrictFinancialPii ? null : row.bank_name || null,
    bank_account_masked: restrictFinancialPii
      ? null
      : includeFullPii
        ? row.bank_account || null
        : maskNik(row.bank_account),
    bank_holder: restrictFinancialPii ? null : row.bank_holder || null,
    review_status: row.review_status || (row.is_active ? "approved" : "pending"),
    review_note: row.review_note || null,
    reviewed_by_name: row.reviewed_by_name || null,
    reviewed_at: row.reviewed_at || null,
    active_shipments: row.active_shipments !== undefined ? Number(row.active_shipments) : 0,
    role: row.role,
    is_active: Boolean(row.is_active),
    avatar_url: row.avatar_url || null,
    created_at: row.created_at || null,
  };
}

export class AuthService {
  static async login(identifier, password) {
    const ident = String(identifier || "").trim();
    const user = await withReadClient(async (client) => {
      const res = await client.query(
        `SELECT id, employee_code, username, password_hash, full_name, nik, phone, email,
                station, hub_id, role, is_active, review_status,
                avatar_url, token_version, failed_attempts, locked_until, created_at
         FROM users
         WHERE id IN (
           SELECT id FROM users WHERE nik = $1
           UNION ALL
           SELECT id FROM users WHERE upper(employee_code) = $2
           UNION ALL
           SELECT id FROM users WHERE lower(username) = $3
         )
         LIMIT 1`,
        [ident, ident.toUpperCase(), ident.toLowerCase()]
      );
      return res.rows[0] || null;
    });

    if (!user) {
      // Constant-time timing shield without looping all users (prevents oracle & CPU DoS)
      verifyPassword(password, DUMMY_PASSWORD_HASH);
      throw new DomainError("Identitas atau kata sandi salah.", 401);
    }

    if (user.locked_until && new Date(user.locked_until) > new Date()) {
      throw new DomainError(
        "Akun sementara dikunci karena terlalu banyak percobaan gagal. Coba lagi beberapa menit.",
        429
      );
    }

    const ok = verifyPassword(password, user.password_hash);
    if (!ok) {
      await withWriteTx(async (client) => {
        const nextFail = Number(user.failed_attempts || 0) + 1;
        const lockSql = nextFail >= 5 ? "clock_timestamp() + interval '5 minutes'" : "NULL";
        await client.query(
          `UPDATE users SET failed_attempts = $1, locked_until = ${lockSql} WHERE id = $2`,
          [nextFail, user.id]
        );
      });
      throw new DomainError("Identitas atau kata sandi salah.", 401);
    }

    if (!user.is_active) {
      if (user.review_status === "pending") {
        throw new ForbiddenError(
          "Pengajuan pendaftaran kurir Anda masih dalam antrean review Admin atau Supervisor. Silakan cek berkala dengan mencoba masuk kembali."
        );
      }
      if (user.review_status === "rejected") {
        throw new ForbiddenError(
          "Pengajuan pendaftaran kurir Anda tidak disetujui (Ditolak). Hubungi Admin Hub penempatan untuk informasi lebih lanjut."
        );
      }
      throw new ForbiddenError("Akun pegawai Anda sedang dinonaktifkan. Hubungi Admin.");
    }

    if (Number(user.failed_attempts || 0) > 0 || user.locked_until) {
      await withWriteTx(async (client) => {
        await client.query(
          "UPDATE users SET failed_attempts = 0, locked_until = NULL WHERE id = $1",
          [user.id]
        );
      });
    }

    const token = createJwt(user);
    return {
      access_token: token,
      token_type: "bearer",
      user: toSafeUser(user, false),
    };
  }

  static async forgotPassword() {
    throw new ForbiddenError(
      "Reset kata sandi mandiri melalui NIK atau email dinonaktifkan demi keamanan akun. Hubungi Superadmin atau Admin untuk mereset kata sandi sementara."
    );
  }

  static async logout(userId) {
    await withWriteTx(async (client) => {
      await client.query(
        "UPDATE users SET token_version = token_version + 1 WHERE id = $1",
        [userId]
      );
      await auditBus.publish(client, {
        actorId: userId,
        action: "USER_LOGOUT",
        targetType: "user",
        targetId: String(userId),
      });
    });
    await redisDel(`lacakin:sess:${userId}`);
    return { ok: true, message: "Sesi berhasil dicabut." };
  }

  static async adminResetPassword(targetId, actor) {
    return withWriteTx(async (client) => {
      const targetRes = await client.query(
        "SELECT id, role, employee_code, full_name FROM users WHERE id = $1 FOR UPDATE",
        [targetId]
      );
      const target = targetRes.rows[0];
      if (!target) {
        throw new NotFoundError("Pegawai tidak ditemukan.");
      }
      if (actor.role === "admin" && ["admin", "superadmin"].includes(target.role)) {
        throw new ForbiddenError("Admin hanya dapat mereset kata sandi akun di bawah level Admin.");
      }
      const tempPassword = crypto.randomBytes(9).toString("base64url");
      await client.query(
        `UPDATE users
         SET password_hash = $1,
             token_version = token_version + 1,
             failed_attempts = 0,
             locked_until = NULL
         WHERE id = $2`,
        [hashPassword(tempPassword), target.id]
      );
      await auditBus.publish(client, {
        actorId: actor.id,
        action: "PASSWORD_RESET_BY_ADMIN",
        targetType: "user",
        targetId: target.employee_code || String(target.id),
        afterData: { reset_by: actor.employee_code || actor.role },
      });
      return {
        ok: true,
        employee_code: target.employee_code,
        full_name: target.full_name,
        temporary_password: tempPassword,
      };
    });
  }

  static async uploadRegistrationDoc(buffer, docType = "ktp") {
    const allowed = new Set(["ktp", "sim", "stnk", "selfie", "bank_book", "ijazah", "skck", "contract"]);
    const cleanType = allowed.has(String(docType || "").toLowerCase())
      ? String(docType).toLowerCase()
      : "ktp";
    const { ext, mime } = validateMediaMagicBytes(buffer, false);
    const objectKey = `courier-docs/${cleanType}-${crypto.randomUUID()}${ext}`;
    const storage = getStorage();
    await storage.put(objectKey, buffer, mime);
    return {
      object_key: objectKey,
      url: `/uploads/${objectKey}`,
    };
  }

  static calculateAgeYears(birthDate, now = new Date()) {
    const b = birthDate instanceof Date ? birthDate : new Date(birthDate);
    if (Number.isNaN(b.getTime())) return null;
    let age = now.getUTCFullYear() - b.getUTCFullYear();
    const mDiff = now.getUTCMonth() - b.getUTCMonth();
    if (mDiff < 0 || (mDiff === 0 && now.getUTCDate() < b.getUTCDate())) {
      age -= 1;
    }
    return age;
  }

  static extractBirthDateFromNik(nik) {
    const clean = String(nik || "").trim();
    if (!/^\d{16}$/.test(clean)) return null;
    let dd = Number(clean.slice(6, 8));
    const mm = Number(clean.slice(8, 10));
    const yy = Number(clean.slice(10, 12));
    if (dd > 40) dd -= 40; // Perempuan pada NIK Indonesia ditambah 40
    if (dd < 1 || dd > 31 || mm < 1 || mm > 12) return null;
    const nowYear2 = new Date().getUTCFullYear() % 100;
    const yyyy = yy <= nowYear2 ? 2000 + yy : 1900 + yy;
    const dt = new Date(Date.UTC(yyyy, mm - 1, dd));
    if (dt.getUTCMonth() !== mm - 1 || dt.getUTCDate() !== dd) return null;
    return dt;
  }

  static async register(input) {
    const uname = input.username.trim().toLowerCase();
    const email = input.email.trim().toLowerCase();
    const role = "kurir"; // Public self-register strictly restricted to kurir (pending approval)
    const seqName = ROLE_SEQUENCE[role];
    const prefix = ROLE_PREFIX[role];

    // Enforce minimum courier age >= 21 years (from birth_date and/or 16-digit NIK)
    const MIN_COURIER_AGE = 21;
    const birthSource = input.birth_date
      ? new Date(`${String(input.birth_date).slice(0, 10)}T00:00:00Z`)
      : this.extractBirthDateFromNik(input.nik);
    if (birthSource) {
      const age = this.calculateAgeYears(birthSource);
      if (age !== null && age < MIN_COURIER_AGE) {
        throw new ValidationError(
          `Pendaftaran ditolak: usia minimal kurir LacakIn adalah ${MIN_COURIER_AGE} tahun (usia terdeteksi ${age} tahun).`
        );
      }
    }

    try {
      const row = await withWriteTx(async (client) => {
        if (!(await isFeatureEnabled(client, "self_register"))) {
          throw new ForbiddenError("Pendaftaran pegawai mandiri sedang dinonaktifkan oleh Superadmin.");
        }
        const seqRes = await client.query(`SELECT nextval('${seqName}') AS n`);
        const empCode = `${prefix}-${String(seqRes.rows[0].n).padStart(4, "0")}`;

        const ins = await client.query(
          `INSERT INTO users (
             employee_code, username, password_hash, full_name, nik, phone, email,
             station, hub_id, role, is_active,
             city_id, district_id, village_id, rt, rw, postal_code,
             vehicle_type, vehicle_model_id, vehicle_year, plate_number, sim_number,
             doc_ktp_url, doc_sim_url, doc_stnk_url, doc_selfie_url, doc_bank_book_url, review_status
           )
           VALUES (
             $1,$2,$3,$4,$5,$6,$7,
             $8,$9,$10,FALSE,
             $11,$12,$13,$14,$15,$16,
             $17,$18,$19,$20,$21,
             $22,$23,$24,$25,$26,'pending'
           )
           RETURNING id, employee_code, username, full_name, nik, phone, email, station, hub_id,
                     role, is_active, avatar_url, doc_ktp_url, doc_sim_url, doc_stnk_url, doc_selfie_url,
                     doc_bank_book_url, review_status, created_at`,
          [
            empCode,
            uname,
            hashPassword(input.password),
            input.full_name.trim(),
            input.nik,
            input.phone.trim(),
            email,
            input.station.trim(),
            input.hub_id ?? null,
            role,
            input.city_id ?? null,
            input.district_id ?? null,
            input.village_id ?? null,
            input.rt ?? null,
            input.rw ?? null,
            input.postal_code ?? null,
            input.vehicle_type ?? null,
            input.vehicle_model_id ?? null,
            input.vehicle_year ?? null,
            input.plate_number ?? null,
            input.sim_number ?? null,
            input.doc_ktp_url ?? null,
            input.doc_sim_url ?? null,
            input.doc_stnk_url ?? null,
            input.doc_selfie_url ?? null,
            input.doc_bank_book_url ?? null,
          ]
        );
        const created = ins.rows[0];
        await auditBus.publish(client, {
          actorId: created.id,
          action: "USER_SELF_REGISTER_PENDING",
          targetType: "user",
          targetId: created.employee_code,
          afterData: { role: created.role, is_active: false, review_status: "pending" },
        });
        return created;
      });

      return {
        status: "pending_approval",
        message: "Pendaftaran berhasil. Dokumen Anda akan ditinjau oleh Admin atau Supervisor sebelum akun aktif.",
        user: toSafeUser(row, false),
      };
    } catch (err) {
      if (err?.code === "23505") {
        throw new ConflictError("Username, NIK, atau Email sudah terdaftar.");
      }
      throw err;
    }
  }

  static async createUserByAdmin(input, actor) {
    if (actor.role === "admin" && ["admin", "superadmin"].includes(input.role)) {
      throw new ForbiddenError("Admin hanya boleh membuat akun di bawah jabatan Admin (Supervisor, Operator, Kurir).");
    }

    const uname = input.username.trim().toLowerCase();
    const email = input.email.trim().toLowerCase();
    const prefix = ROLE_PREFIX[input.role] || "PGW";
    const seqName = ROLE_SEQUENCE[input.role] || "emp_seq_adm";

    try {
      const row = await withWriteTx(async (client) => {
        if (seqName === "emp_seq_adm") {
          await client.query("CREATE SEQUENCE IF NOT EXISTS emp_seq_adm START 10");
        }
        const seqRes = await client.query(`SELECT nextval('${seqName}') AS n`);
        const empCode = `${prefix}-${String(seqRes.rows[0].n).padStart(4, "0")}`;

        const ins = await client.query(
          `INSERT INTO users (
             employee_code, username, password_hash, full_name, nik, phone, email,
             station, hub_id, role, is_active, review_status,
             department, job_title, employment_status, join_date,
             gender, birth_place, birth_date, address_domicile, education_last,
             emergency_contact_name, emergency_contact_relation, emergency_contact_phone,
             npwp, bpjs_kes, bpjs_tk, bank_name, bank_account, bank_holder,
             city_id, district_id, village_id, rt, rw, postal_code,
             vehicle_type, vehicle_model_id, vehicle_year, plate_number, sim_number,
             doc_ktp_url, doc_sim_url, doc_stnk_url, doc_selfie_url,
             doc_ijazah_url, doc_skck_url, doc_contract_url, doc_bank_book_url
           )
           VALUES (
             $1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,'approved',
             $12,$13,$14,$15,$16,$17,$18,$19,$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,
             $30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$40,$41,$42,$43,$44,$45,$46,$47,$48
           )
           RETURNING *`,
          [
            empCode,
            uname,
            hashPassword(input.password),
            input.full_name.trim(),
            input.nik,
            input.phone.trim(),
            email,
            input.station.trim(),
            input.hub_id ?? null,
            input.role,
            input.is_active !== false,
            input.department?.trim() || null,
            input.job_title?.trim() || null,
            input.employment_status || "PKWTT",
            input.join_date || null,
            input.gender || null,
            input.birth_place?.trim() || null,
            input.birth_date || null,
            input.address_domicile?.trim() || null,
            input.education_last?.trim() || null,
            input.emergency_contact_name?.trim() || null,
            input.emergency_contact_relation?.trim() || null,
            input.emergency_contact_phone?.trim() || null,
            input.npwp?.trim() || null,
            input.bpjs_kes?.trim() || null,
            input.bpjs_tk?.trim() || null,
            input.bank_name?.trim() || null,
            input.bank_account?.trim() || null,
            input.bank_holder?.trim() || null,
            input.city_id ?? null,
            input.district_id ?? null,
            input.village_id ?? null,
            input.rt?.trim() || null,
            input.rw?.trim() || null,
            input.postal_code?.trim() || null,
            input.vehicle_type || null,
            input.vehicle_model_id ?? null,
            input.vehicle_year ?? null,
            input.plate_number?.trim() || null,
            input.sim_number?.trim() || null,
            input.doc_ktp_url || null,
            input.doc_sim_url || null,
            input.doc_stnk_url || null,
            input.doc_selfie_url || null,
            input.doc_ijazah_url || null,
            input.doc_skck_url || null,
            input.doc_contract_url || null,
            input.doc_bank_book_url || null,
          ]
        );
        const created = ins.rows[0];
        await auditBus.publish(client, {
          actorId: actor.id,
          action: "USER_CREATED_BY_ADMIN",
          targetType: "user",
          targetId: created.employee_code,
          afterData: { role: created.role, is_active: created.is_active, station: created.station },
        });
        return created;
      });

      return {
        message: `Akun ${row.full_name} (${row.employee_code}) berhasil dibuat dan diaktifkan.`,
        user: toSafeUser(row, actor.role === "superadmin"),
      };
    } catch (err) {
      if (err?.code === "23505") {
        throw new ConflictError("Username, NIK, atau Email sudah terdaftar.");
      }
      throw err;
    }
  }

  static async getMe(userId) {
    const row = await withReadClient(async (client) => {
      const res = await client.query(
        `SELECT id, employee_code, username, full_name, nik, phone, email, station, hub_id, role, is_active, avatar_url, created_at
         FROM users WHERE id = $1`,
        [userId]
      );
      return res.rows[0] || null;
    });
    if (!row) throw new NotFoundError("Akun pengguna tidak ditemukan");
    return { ...toSafeUser(row, false), served_by_node: config.nodeName };
  }

  static async updateMe(userId, body) {
    try {
      const updated = await withWriteTx(async (client) => {
        const curRes = await client.query(
          `SELECT id, employee_code, username, password_hash, full_name, nik, phone, email,
                  station, hub_id, role, is_active, avatar_url, token_version, created_at
           FROM users WHERE id = $1 FOR UPDATE`,
          [userId]
        );
        const cur = curRes.rows[0];
        if (!cur) throw new NotFoundError("Akun tidak ditemukan");

        const newUname = body.username ? body.username.trim().toLowerCase() : cur.username;
        const newEmail = body.email ? body.email.trim().toLowerCase() : cur.email;
        const newFname = body.full_name ? body.full_name.trim() : cur.full_name;
        const newPhone = body.phone ? body.phone.trim() : cur.phone;
        let newHash = cur.password_hash;
        let newTokenVersion = Number(cur.token_version ?? 1);
        let newAvatar = cur.avatar_url;

        if (body.new_password) {
          if (!body.current_password || !verifyPassword(body.current_password, cur.password_hash)) {
            throw new DomainError("Kata sandi saat ini tidak sesuai", 400);
          }
          newHash = hashPassword(body.new_password);
          newTokenVersion += 1; // Revoke old sessions
        }

        if (body.remove_avatar) {
          newAvatar = null;
        } else if (body.avatar_base64) {
          const raw = Buffer.from(body.avatar_base64, "base64");
          if (raw.length > config.maxUploadBytes) {
            throw new DomainError("Ukuran foto profil maksimal 5 MB", 413);
          }
          const { ext, mime } = validateMediaMagicBytes(raw, false);
          const key = `avatar_${crypto.randomUUID().replace(/-/g, "")}${ext}`;
          await getStorage().put(key, raw, mime);
          newAvatar = `/uploads/${key}`;
        }

        const upd = await client.query(
          `UPDATE users
           SET full_name = $1, username = $2, phone = $3, email = $4,
               password_hash = $5, avatar_url = $6, token_version = $7
           WHERE id = $8
           RETURNING id, employee_code, username, full_name, nik, phone, email, station, hub_id, role, is_active, avatar_url, token_version, created_at`,
          [newFname, newUname, newPhone, newEmail, newHash, newAvatar, newTokenVersion, userId]
        );
        return upd.rows[0];
      });

      const token = createJwt(updated);
      return { access_token: token, token_type: "bearer", user: toSafeUser(updated, false) };
    } catch (err) {
      if (err?.code === "23505") {
        throw new ConflictError("Username atau Email sudah digunakan oleh pegawai lain.");
      }
      throw err;
    }
  }

  static async listUsers(actorRole) {
    const rows = await withReadClient(async (client) => {
      const res = await client.query(
        `SELECT u.id, u.employee_code, u.username, u.full_name, u.nik, u.phone, u.email,
                u.station, u.hub_id, h.code AS hub_code, h.name AS hub_name,
                c.name AS city_name, d.name AS district_name, v.name AS village_name,
                u.rt, u.rw, u.postal_code,
                u.vehicle_type, vm.brand AS vehicle_brand, vm.model AS vehicle_model,
                u.vehicle_year, u.plate_number AS license_plate, u.sim_number,
                u.doc_ktp_url, u.doc_sim_url, u.doc_stnk_url, u.doc_selfie_url,
                u.doc_ijazah_url, u.doc_skck_url, u.doc_contract_url,
                u.birth_place, u.birth_date, u.gender, u.address_domicile,
                u.department, u.job_title, u.employment_status, u.join_date, u.contract_end_date, u.education_last,
                u.emergency_contact_name, u.emergency_contact_relation, u.emergency_contact_phone,
                u.npwp, u.bpjs_kes, u.bpjs_tk, u.bank_name, u.bank_account, u.bank_holder,
                u.review_status, u.review_note, u.reviewed_at,
                rb.full_name AS reviewed_by_name,
                u.role, u.is_active, u.avatar_url, u.created_at,
                (SELECT count(*)::int
                 FROM shipment_assignments sa
                 JOIN shipments s ON s.code = sa.shipment_code
                 WHERE sa.courier_id = u.id
                   AND sa.is_active = TRUE
                   AND s.deleted_at IS NULL
                   AND s.current_status NOT IN ('SELESAI', 'BATAL', 'RETUR')
                ) AS active_shipments
         FROM users u
         LEFT JOIN hubs h ON h.id = u.hub_id
         LEFT JOIN cities c ON c.id = u.city_id
         LEFT JOIN districts d ON d.id = u.district_id
         LEFT JOIN villages v ON v.id = u.village_id
         LEFT JOIN vehicle_models vm ON vm.id = u.vehicle_model_id
         LEFT JOIN users rb ON rb.id = u.reviewed_by
         ORDER BY u.id ASC`
      );
      return res.rows;
    });
    return rows.map((r) =>
      toSafeUser(r, actorRole === "superadmin", actorRole === "supervisor")
    );
  }

  static async listCourierApplications(actorRole) {
    const all = await AuthService.listUsers(actorRole);
    return all.filter((u) => u.role === "kurir");
  }

  static async reviewCourierApplication(targetId, { review_status, review_note = null }, actor) {
    const updated = await withWriteTx(async (client) => {
      const tRes = await client.query(
        `SELECT id, employee_code, role, hub_id, is_active, review_status, review_note, token_version
         FROM users WHERE id = $1 FOR UPDATE`,
        [targetId]
      );
      const target = tRes.rows[0];
      if (!target) throw new NotFoundError("Data kurir tidak ditemukan");
      if (target.role !== "kurir") {
        throw new ForbiddenError("Review dokumen hanya berlaku untuk akun kurir.");
      }
      if (actor.role === "supervisor" && actor.hub_id && Number(target.hub_id) !== Number(actor.hub_id)) {
        throw new ForbiddenError("Supervisor hanya dapat mereview pengajuan kurir pada hub penempatannya.");
      }

      const nextActive = review_status === "approved";
      const shouldRevoke = !nextActive;
      const upd = await client.query(
        `UPDATE users
         SET review_status = $1,
             review_note = $2,
             reviewed_by = $3,
             reviewed_at = clock_timestamp(),
             is_active = $4,
             token_version = CASE WHEN $5 THEN token_version + 1 ELSE token_version END
         WHERE id = $6
         RETURNING id, employee_code, username, full_name, nik, phone, email, station, hub_id,
                   role, is_active, avatar_url, doc_ktp_url, doc_sim_url, doc_stnk_url, doc_selfie_url,
                   review_status, review_note, reviewed_at, created_at`,
        [
          review_status,
          review_note ? String(review_note).trim() : null,
          actor.id,
          nextActive,
          shouldRevoke,
          target.id,
        ]
      );

      await auditBus.publish(client, {
        actorId: actor.id,
        action: `COURIER_APPLICATION_${review_status.toUpperCase()}`,
        targetType: "user",
        targetId: target.employee_code,
        beforeData: { is_active: target.is_active, review_status: target.review_status },
        afterData: { is_active: nextActive, review_status, review_note },
      });

      return upd.rows[0];
    });
    await redisDel(`lacakin:sess:${updated.id}`);
    return toSafeUser(updated, actor.role === "superadmin", actor.role === "supervisor");
  }

  static async updateUser(targetId, body, actor) {
    const updated = await withWriteTx(async (client) => {
      const tRes = await client.query(
        "SELECT id, employee_code, role, is_active, station, hub_id, token_version FROM users WHERE id = $1 FOR UPDATE",
        [targetId]
      );
      const target = tRes.rows[0];
      if (!target) throw new NotFoundError("Pegawai tidak ditemukan");

      if (target.id === actor.id && body.is_active === false) {
        throw new DomainError("Anda tidak dapat menonaktifkan akun Anda sendiri", 400);
      }
      if (target.id === actor.id && body.role && body.role !== target.role) {
        throw new DomainError("Anda tidak dapat mengubah jabatan akun Anda sendiri", 400);
      }

      if (actor.role === "admin") {
        if (target.role === "superadmin" || target.role === "admin") {
          throw new ForbiddenError("Admin hanya boleh mengelola role di bawah Admin.");
        }
        if (body.role === "superadmin" || body.role === "admin") {
          throw new ForbiddenError("Admin tidak dapat menaikkan jabatan menjadi Admin atau Superadmin.");
        }
      }

      const newActive = body.is_active === undefined ? target.is_active : body.is_active;
      const newRole = body.role === undefined ? target.role : body.role;
      const newStation = body.station === undefined ? target.station : body.station.trim();
      const newHubId = body.hub_id === undefined ? target.hub_id : body.hub_id;

      // Guarantee at least one active superadmin always remains
      if (target.role === "superadmin" && (!newActive || newRole !== "superadmin")) {
        const saRes = await client.query(
          "SELECT id FROM users WHERE role = 'superadmin' AND is_active = TRUE FOR UPDATE"
        );
        if (saRes.rows.length <= 1) {
          throw new DomainError("Sistem harus memiliki minimal satu Superadmin aktif.", 400);
        }
      }

      const shouldRevoke = newActive !== target.is_active || newRole !== target.role;
      const nextTv = Number(target.token_version ?? 1) + (shouldRevoke ? 1 : 0);

      const upd = await client.query(
        `UPDATE users
         SET is_active = $1, role = $2, station = $3, hub_id = $4, token_version = $5,
             department = COALESCE($6, department),
             job_title = COALESCE($7, job_title),
             employment_status = COALESCE($8, employment_status),
             join_date = COALESCE($9, join_date),
             contract_end_date = COALESCE($10, contract_end_date),
             address_domicile = COALESCE($11, address_domicile),
             education_last = COALESCE($12, education_last),
             emergency_contact_name = COALESCE($13, emergency_contact_name),
             emergency_contact_relation = COALESCE($14, emergency_contact_relation),
             emergency_contact_phone = COALESCE($15, emergency_contact_phone),
             npwp = COALESCE($16, npwp),
             bpjs_kes = COALESCE($17, bpjs_kes),
             bpjs_tk = COALESCE($18, bpjs_tk),
             bank_name = COALESCE($19, bank_name),
             bank_account = COALESCE($20, bank_account),
             bank_holder = COALESCE($21, bank_holder)
         WHERE id = $22
         RETURNING *`,
        [
          newActive,
          newRole,
          newStation,
          newHubId,
          nextTv,
          body.department ?? null,
          body.job_title ?? null,
          body.employment_status ?? null,
          body.join_date ?? null,
          body.contract_end_date ?? null,
          body.address_domicile ?? null,
          body.education_last ?? null,
          body.emergency_contact_name ?? null,
          body.emergency_contact_relation ?? null,
          body.emergency_contact_phone ?? null,
          body.npwp ?? null,
          body.bpjs_kes ?? null,
          body.bpjs_tk ?? null,
          body.bank_name ?? null,
          body.bank_account ?? null,
          body.bank_holder ?? null,
          targetId,
        ]
      );

      await auditBus.publish(client, {
        actorId: actor.id,
        action: "USER_UPDATED",
        targetType: "user",
        targetId: target.employee_code,
        beforeData: { is_active: target.is_active, role: target.role, station: target.station, hub_id: target.hub_id },
        afterData: { is_active: newActive, role: newRole, station: newStation, hub_id: newHubId },
      });

      return upd.rows[0];
    });
    await redisDel(`lacakin:sess:${updated.id}`);
    return toSafeUser(updated, actor.role === "superadmin", actor.role === "supervisor");
  }

  static async uploadEmployeeDoc(targetId, buffer, docType, actor) {
    const colMap = {
      ktp: "doc_ktp_url",
      ijazah: "doc_ijazah_url",
      skck: "doc_skck_url",
      contract: "doc_contract_url",
      bank_book: "doc_bank_book_url",
    };
    const col = colMap[String(docType || "").toLowerCase()];
    if (!col) throw new DomainError("Jenis dokumen pegawai tidak valid.", 422);

    const { ext, mime } = validateMediaMagicBytes(buffer, false);
    const objectKey = `employee-docs/${targetId}-${docType}-${crypto.randomUUID()}${ext}`;
    const storage = getStorage();
    await storage.put(objectKey, buffer, mime);
    const url = `/uploads/${objectKey}`;

    const updated = await withWriteTx(async (client) => {
      const res = await client.query(
        `UPDATE users SET ${col} = $1 WHERE id = $2 RETURNING *`,
        [url, targetId]
      );
      if (!res.rows.length) throw new NotFoundError("Pegawai tidak ditemukan");
      await auditBus.publish(client, {
        actorId: actor.id,
        action: "EMPLOYEE_DOC_UPLOADED",
        targetType: "user",
        targetId: res.rows[0].employee_code,
        afterData: { doc_type: docType, url },
      });
      return res.rows[0];
    });
    return toSafeUser(updated, actor.role === "superadmin", actor.role === "supervisor");
  }

  static async deleteEmployeeDoc(targetId, docType, actor) {
    const colMap = {
      ktp: "doc_ktp_url",
      sim: "doc_sim_url",
      stnk: "doc_stnk_url",
      selfie: "doc_selfie_url",
      ijazah: "doc_ijazah_url",
      skck: "doc_skck_url",
      contract: "doc_contract_url",
      bank_book: "doc_bank_book_url",
    };
    const col = colMap[String(docType || "").toLowerCase()];
    if (!col) throw new DomainError("Jenis dokumen pegawai tidak valid.", 422);

    const updated = await withWriteTx(async (client) => {
      const existing = await client.query(`SELECT id, employee_code, ${col} AS old_url FROM users WHERE id = $1`, [targetId]);
      if (!existing.rows.length) throw new NotFoundError("Pegawai tidak ditemukan");
      const oldUrl = existing.rows[0].old_url;

      const res = await client.query(`UPDATE users SET ${col} = NULL WHERE id = $1 RETURNING *`, [targetId]);
      if (oldUrl && oldUrl.startsWith("/uploads/employee-docs/")) {
        const key = oldUrl.replace(/^\/uploads\//, "");
        await getStorage().delete(key).catch(() => { });
      }
      await auditBus.publish(client, {
        actorId: actor.id,
        action: "EMPLOYEE_DOC_DELETED",
        targetType: "user",
        targetId: res.rows[0].employee_code,
        beforeData: { doc_type: docType, url: oldUrl },
      });
      return res.rows[0];
    });
    return toSafeUser(updated, actor.role === "superadmin", actor.role === "supervisor");
  }

  static async getPublicSettings() {
    const rows = await withReadClient(async (client) => {
      const res = await client.query("SELECT key, enabled FROM system_settings");
      return res.rows;
    });
    return Object.fromEntries(rows.map((r) => [r.key, r.enabled]));
  }

  static async listSettings() {
    return withReadClient(async (client) => {
      const res = await client.query(
        "SELECT key, enabled, label, description, updated_at FROM system_settings ORDER BY key ASC"
      );
      return res.rows;
    });
  }

  static async updateSetting(key, enabled, actor) {
    return withWriteTx(async (client) => {
      const beforeRes = await client.query("SELECT key, enabled FROM system_settings WHERE key = $1 FOR UPDATE", [key]);
      if (!beforeRes.rows.length) throw new NotFoundError("Pengaturan fitur tidak ditemukan");
      const res = await client.query(
        `UPDATE system_settings SET enabled = $1, updated_at = clock_timestamp()
         WHERE key = $2
         RETURNING key, enabled, label, description, updated_at`,
        [enabled, key]
      );
      await auditBus.publish(client, {
        actorId: actor.id,
        action: "SETTING_UPDATED",
        targetType: "system_setting",
        targetId: key,
        beforeData: beforeRes.rows[0],
        afterData: { key, enabled },
      });
      return res.rows[0];
    });
  }

  static async listBackups() {
    const files = [];
    try {
      const names = await fs.readdir(config.backupDir);
      for (const name of names) {
        if (!name.startsWith("logistik_") || !name.endsWith(".dump")) continue;
        const full = path.join(config.backupDir, name);
        const st = await fs.stat(full);
        let sha256 = "";
        try {
          const rawSha = await fs.readFile(`${full}.sha256`, "utf8");
          sha256 = rawSha.trim().split(/\s+/)[0] || "";
        } catch {
          /* sha file optional */
        }
        files.push({
          name,
          size_bytes: st.size,
          sha256,
          created_at: st.mtime.toISOString(),
        });
      }
      files.sort((a, b) => b.created_at.localeCompare(a.created_at));
    } catch {
      /* backup dir may not exist locally */
    }

    let dbCluster = {
      role: "Primary + Multi Read Replica",
      standby_count: 0,
      synchronous_commit: "off",
      synchronous_standby_names: "",
      rpo_zero: false,
      standbys: [],
    };
    let sharding = {
      enabled: false,
      strategy: "PostgreSQL 16 Declarative HASH (MODULUS 2) + postgres_fdw",
      shards: [],
      total_sharded_shipments: 0,
      total_sharded_events: 0,
    };

    try {
      const liveDb = await withWriteTx(async (client) => {
        const rec = await client.query("SELECT pg_is_in_recovery() AS r");
        const syncCfg = await client.query(
          "SELECT current_setting('synchronous_commit') AS sc, current_setting('synchronous_standby_names') AS ssn"
        );
        const rep = await client.query(
          `SELECT application_name, client_addr::text AS client_addr, state, sync_state,
                  sent_lsn::text AS sent_lsn, flush_lsn::text AS flush_lsn, replay_lsn::text AS replay_lsn
           FROM pg_stat_replication
           ORDER BY sync_state DESC, application_name ASC`
        );

        let shardStats = null;
        try {
          const sRes = await client.query(
            `SELECT
               (SELECT count(*)::int FROM sharded_shipments_p0) AS s1_shipments,
               (SELECT count(*)::int FROM sharded_shipments_p1) AS s2_shipments,
               (SELECT count(*)::int FROM sharded_tracking_events_p0) AS s1_events,
               (SELECT count(*)::int FROM sharded_tracking_events_p1) AS s2_events,
               (SELECT COALESCE(json_agg(code), '[]'::json) FROM (SELECT code FROM sharded_shipments_p0 ORDER BY created_at DESC LIMIT 3) t0) AS s1_samples,
               (SELECT COALESCE(json_agg(code), '[]'::json) FROM (SELECT code FROM sharded_shipments_p1 ORDER BY created_at DESC LIMIT 3) t1) AS s2_samples`
          );
          shardStats = sRes.rows[0];
        } catch {
          /* sharding tables optional if shard nodes warming up */
        }

        return {
          isRecovery: rec.rows[0].r,
          sc: syncCfg.rows[0].sc,
          ssn: syncCfg.rows[0].ssn,
          standbys: rep.rows,
          shardStats,
        };
      });

      const hasSyncStandby = liveDb.standbys.some((s) => s.sync_state === "sync" || s.sync_state === "quorum");
      dbCluster = {
        role: liveDb.isRecovery ? "Promoted Standby" : "Primary (Read-Write)",
        standby_count: liveDb.standbys.length,
        synchronous_commit: liveDb.sc,
        synchronous_standby_names: liveDb.ssn,
        rpo_zero: liveDb.sc === "on" && Boolean(liveDb.ssn) && hasSyncStandby,
        standbys: liveDb.standbys,
      };

      if (liveDb.shardStats) {
        const st = liveDb.shardStats;
        sharding = {
          enabled: true,
          strategy: "PostgreSQL 16 Declarative HASH(code) + postgres_fdw",
          total_sharded_shipments: st.s1_shipments + st.s2_shipments,
          total_sharded_events: st.s1_events + st.s2_events,
          shards: [
            {
              node: "lacakin-db-shard-1",
              partition: "MODULUS 2, REMAINDER 0",
              shipments: st.s1_shipments,
              events: st.s1_events,
              samples: st.s1_samples || [],
            },
            {
              node: "lacakin-db-shard-2",
              partition: "MODULUS 2, REMAINDER 1",
              shipments: st.s2_shipments,
              events: st.s2_events,
              samples: st.s2_samples || [],
            },
          ],
        };
      }
    } catch {
      /* degraded */
    }

    const redisAlive = await import("../infra/redis.js")
      .then((m) => m.redisPing())
      .catch(() => false);

    return {
      app_node: config.nodeName,
      interval_seconds: config.backupInterval,
      retention_hours: 24,
      offsite_retention_days: 30,
      offsite_remote: process.env.RCLONE_REMOTE || null,
      storage: "Dedicated DR Backup Volume (/backups) + Off-Site Cloud Sync (rclone)",
      redis_session_cache: redisAlive ? "ACTIVE (RAM-only, Fail-Open)" : "FALLBACK (PostgreSQL)",
      db_cluster: dbCluster,
      sharding,
      files,
    };
  }
}
