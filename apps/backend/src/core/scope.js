import { ForbiddenError } from "../domain/errors.js";

/**
 * Write-scope authorization (Anti-IDOR) for mutations on shipments.
 * - superadmin / admin: unrestricted across hubs
 * - kurir: assigned shipment, or claimable BOOKED shipment at the same origin hub (if paid/COD)
 * - operator / supervisor: shipment belonging to actor's hub (origin_hub_id or dest_hub_id)
 */
export function assertCanMutate(actor, shipment, assign = null) {
  if (!actor) throw new ForbiddenError("Autentikasi diperlukan.");
  const role = actor.role;
  if (role === "superadmin" || role === "admin") return;

  if (role === "kurir") {
    const mine = assign && Number(assign.courier_id) === Number(actor.id);
    const isUnpaidOnline = shipment.channel === "ONLINE" && shipment.payment_status === "UNPAID";
    const sameOriginHub = !actor.hub_id || Number(shipment.origin_hub_id) === Number(actor.hub_id);
    const claimable = !assign && shipment.current_status === "BOOKED" && !isUnpaidOnline && sameOriginHub;
    if (!mine && !claimable) {
      throw new ForbiddenError("Paket ini bukan tugas Anda atau berada di luar wilayah hub Anda.");
    }
    return;
  }

  const h = Number(actor.hub_id);
  const sameHub =
    Boolean(h) &&
    (Number(shipment.origin_hub_id) === h || Number(shipment.dest_hub_id) === h);
  if (!sameHub) {
    throw new ForbiddenError("Paket ini berada di luar cakupan hub Anda.");
  }
}
