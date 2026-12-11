import { ForbiddenError, InvalidTransitionError } from "./errors.js";

export const ShipmentStatus = Object.freeze({
  BOOKED: "BOOKED",
  DIPICKUP: "DIPICKUP",
  DITERIMA: "DITERIMA",
  DISIMPAN: "DISIMPAN",
  DALAM_PERJALANAN: "DALAM_PERJALANAN",
  DIKIRIM: "DIKIRIM",
  GAGAL_KIRIM: "GAGAL_KIRIM",
  RETUR: "RETUR",
  BATAL: "BATAL",
  SELESAI: "SELESAI",
});

export const TERMINAL_STATUSES = new Set([
  ShipmentStatus.SELESAI,
  ShipmentStatus.RETUR,
  ShipmentStatus.BATAL,
]);

const TRANSITION_RULES = new Map([
  ["BOOKED->DIPICKUP", { roles: new Set(["kurir", "operator", "admin", "superadmin"]), requiresProof: true }],
  ["BOOKED->DITERIMA", { roles: new Set(["kurir", "operator", "admin", "superadmin"]), requiresProof: true }],
  ["BOOKED->BATAL", { roles: new Set(["operator", "admin", "superadmin"]), requiresProof: false }],
  ["DIPICKUP->DITERIMA", { roles: new Set(["kurir", "operator", "admin", "superadmin"]), requiresProof: true }],
  ["DIPICKUP->DISIMPAN", { roles: new Set(["operator", "admin", "superadmin"]), requiresProof: true }],
  // Direct point-to-point delivery (khusus layanan Same Day / SDY tanpa singgah gudang)
  ["DIPICKUP->DIKIRIM", { roles: new Set(["kurir", "operator", "admin", "superadmin"]), requiresProof: true, sdyOnly: true }],
  ["DITERIMA->DISIMPAN", { roles: new Set(["operator", "admin", "superadmin"]), requiresProof: true }],
  ["DITERIMA->DALAM_PERJALANAN", { roles: new Set(["operator", "kurir", "admin", "superadmin"]), requiresProof: true }],
  // Direct local dispatch dari hub terdekat untuk pengiriman dalam 1 kota atau Same Day
  ["DITERIMA->DIKIRIM", { roles: new Set(["operator", "kurir", "admin", "superadmin"]), requiresProof: true, intraCityOrSdy: true }],
  ["DITERIMA->BATAL", { roles: new Set(["admin", "superadmin"]), requiresProof: false }],
  ["DISIMPAN->DALAM_PERJALANAN", { roles: new Set(["operator", "kurir", "admin", "superadmin"]), requiresProof: true }],
  ["DISIMPAN->DIKIRIM", { roles: new Set(["operator", "kurir", "admin", "superadmin"]), requiresProof: true }],
  ["DALAM_PERJALANAN->DISIMPAN", { roles: new Set(["operator", "admin", "superadmin"]), requiresProof: true }],
  ["DALAM_PERJALANAN->DIKIRIM", { roles: new Set(["operator", "kurir", "admin", "superadmin"]), requiresProof: true }],
  ["DIKIRIM->SELESAI", { roles: new Set(["kurir", "operator", "admin", "superadmin"]), requiresProof: true }],
  ["DIKIRIM->GAGAL_KIRIM", { roles: new Set(["kurir", "operator", "admin", "superadmin"]), requiresProof: true }],
  ["GAGAL_KIRIM->DIKIRIM", { roles: new Set(["kurir", "operator", "admin", "superadmin"]), requiresProof: true }],
  ["GAGAL_KIRIM->DISIMPAN", { roles: new Set(["operator", "admin", "superadmin"]), requiresProof: true }],
  ["GAGAL_KIRIM->RETUR", { roles: new Set(["operator", "admin", "superadmin"]), requiresProof: true }],
]);

/**
 * State Pattern: Enforces valid shipment status transitions and role permissions.
 */
export class ShipmentStateMachine {
  static allowedNext(currentStatus) {
    const prefix = `${currentStatus}->`;
    const result = [];
    for (const key of TRANSITION_RULES.keys()) {
      if (key.startsWith(prefix)) result.push(key.slice(prefix.length));
    }
    return result;
  }

  static validate(currentStatus, nextStatus, role, context = {}) {
    if (TERMINAL_STATUSES.has(currentStatus)) {
      throw new InvalidTransitionError(
        `Status ${currentStatus} bersifat final dan tidak dapat diubah lagi ke ${nextStatus}.`
      );
    }
    const rule = TRANSITION_RULES.get(`${currentStatus}->${nextStatus}`);
    if (!rule) {
      const allowed = this.allowedNext(currentStatus);
      throw new InvalidTransitionError(
        `Transisi status tidak valid: ${currentStatus} -> ${nextStatus}. Status berikutnya yang diizinkan: ${allowed.join(", ") || "tidak ada"}.`
      );
    }
    if (!rule.roles.has(role)) {
      throw new ForbiddenError(
        `Role '${role}' tidak berwenang mengubah status dari ${currentStatus} ke ${nextStatus}.`
      );
    }
    const svc = String(context.serviceCode || "").toUpperCase();
    if (rule.sdyOnly && svc && svc !== "SDY") {
      throw new InvalidTransitionError(
        `Pengantaran langsung (DIPICKUP -> DIKIRIM tanpa Hub) hanya tersedia untuk layanan Same Day (SDY). Paket ${svc} harus masuk ke Hub terdekat (DITERIMA) terlebih dahulu.`
      );
    }
    if (rule.intraCityOrSdy && context.sameCity === false && svc && svc !== "SDY") {
      throw new InvalidTransitionError(
        `Paket ${svc} antar kota harus melalui proses sortir dan perjalanan lintas hub (DISIMPAN atau DALAM_PERJALANAN) sebelum diantar kurir tujuan.`
      );
    }
    return rule.requiresProof;
  }
}
