import { ValidationError } from "./errors.js";
import {
  describeTransportMode,
  estimateRouteDistance,
  formatVehicleDisplay,
  isArchipelagoDistrict,
  recommendVehicle,
} from "./eastJavaGeo.js";

export const SDY_CUTOFF_HOUR_WIB = 15; // Maksimal pukul 15:00 WIB agar paket dapat tiba di hari yang sama
export const MIN_INSURANCE_COST = 2500; // Premi asuransi minimal Rp 2.500
export const MAX_DECLARED_VALUE = 50_000_000; // Batas maksimal nilai barang pertanggungan Rp 50.000.000

export function getWibHour(now = new Date()) {
  const d = now instanceof Date ? now : new Date(now);
  const utcMs = d.getTime() + d.getTimezoneOffset() * 60_000;
  const wib = new Date(utcMs + 7 * 3_600_000);
  return wib.getHours() + wib.getMinutes() / 60;
}

function roundToNearest500(value) {
  return Math.round(Number(value || 0) / 500) * 500;
}

/**
 * Strategy Pattern: Server-side tariff calculation supporting
 * intra-district, intra-city (district-to-district), and inter-city East Java pricing,
 * plus automatic fleet matching (weight + max side dimension) and transport mode breakdown.
 */
export class StandardTariffStrategy {
  calculate(rule, input) {
    const weightKg = Number(input.weight_kg);
    const lengthCm = Number(input.length_cm || 0);
    const widthCm = Number(input.width_cm || 0);
    const heightCm = Number(input.height_cm || 0);
    const maxSideCm = Math.max(lengthCm, widthCm, heightCm);
    const declaredValue = Number(input.declared_value || 0);
    const useInsurance = Boolean(input.use_insurance);

    if (!(weightKg > 0)) {
      throw new ValidationError("Berat paket harus lebih besar dari 0 kg.");
    }
    if (lengthCm < 0 || widthCm < 0 || heightCm < 0) {
      throw new ValidationError("Dimensi paket tidak boleh bernilai negatif.");
    }
    if (declaredValue < 0) {
      throw new ValidationError("Nilai barang tidak boleh bernilai negatif.");
    }
    if (declaredValue > MAX_DECLARED_VALUE) {
      throw new ValidationError(
        `Nilai barang melebihi batas maksimal pertanggungan (Rp ${MAX_DECLARED_VALUE.toLocaleString("id-ID")}).`
      );
    }

    let volumetric = 0;
    if (lengthCm > 0 && widthCm > 0 && heightCm > 0) {
      volumetric = Number(((lengthCm * widthCm * heightCm) / Number(rule.volumetric_divisor)).toFixed(2));
    }

    const effective = Math.max(weightKg, volumetric);
    const chargeable = Math.max(1, Math.ceil(effective));

    if (chargeable > Number(rule.max_weight_kg)) {
      throw new ValidationError(
        `Berat tertagih (${chargeable} kg) melebihi batas maksimal layanan ${rule.service_code} (${rule.max_weight_kg} kg).`
      );
    }

    // Auto-switch fleet rule: packages with side > 50 cm or chargeable > 20 kg exceed motorcycle capacity
    if (rule.service_code !== "KRG" && (maxSideCm > 50 || chargeable > 20)) {
      throw new ValidationError(
        `Ukuran atau berat paket (${chargeable} kg, sisi terpanjang ${maxSideCm} cm) melebihi kapasitas Sepeda Motor dan dialihkan ke layanan Kargo.`
      );
    }

    const geo = estimateRouteDistance({
      originCityId: input.origin_city_id,
      destCityId: input.dest_city_id,
      originCityName: rule.origin_city,
      destCityName: rule.dest_city,
      originDistrictId: input.origin_district_id,
      destDistrictId: input.dest_district_id,
    });

    if (
      (rule.service_code === "EXP" || rule.service_code === "SDY") &&
      (isArchipelagoDistrict(input.origin_district_name) || isArchipelagoDistrict(input.dest_district_name))
    ) {
      throw new ValidationError(
        `Layanan ${rule.service_name} tidak tersedia untuk rute kepulauan (${input.dest_district_name || input.origin_district_name}) karena penyeberangan laut tidak memenuhi SLA cepat. Silakan pilih layanan Reguler atau Kargo.`
      );
    }

    if (rule.service_code === "SDY") {
      if (input.enforce_cutoff !== false) {
        const wibHour = getWibHour(input.now || new Date());
        if (wibHour >= SDY_CUTOFF_HOUR_WIB) {
          throw new ValidationError(
            `Layanan Same Day hanya tersedia untuk pemesanan sebelum pukul ${String(SDY_CUTOFF_HOUR_WIB).padStart(2, "0")}:00 WIB agar paket dapat tiba di hari yang sama.`
          );
        }
      }
      if (geo.route_scope === "INTER_CITY" && geo.estimated_distance_km > 45) {
        throw new ValidationError(
          `Layanan Same Day hanya tersedia untuk pengiriman dalam kota yang sama atau antar kota bertetangga maksimal 45 km (jarak rute ini ${geo.estimated_distance_km} km).`
        );
      }
    }

    let basePrice = Number(rule.base_price);
    let distanceSurcharge = 0;
    let extraKgCost = (chargeable - 1) * Number(rule.per_kg);
    let pricingFormulaNote = `Tarif dasar ${rule.service_code}`;

    if (rule.service_code === "KRG") {
      // KRG base price covers 1-5 kg first; > 100 kg uses monotonic weight + distance surcharge
      if (geo.route_scope !== "INTER_CITY") {
        basePrice = roundToNearest500(basePrice * 0.85);
      }
      if (chargeable <= 5) {
        extraKgCost = 0;
        pricingFormulaNote = "Tarif dasar Kargo (mencakup 1-5 kg pertama)";
      } else if (chargeable <= 100) {
        extraKgCost = (chargeable - 5) * Number(rule.per_kg);
        pricingFormulaNote = "Tarif Kargo 1-5 kg pertama ditambah berat lanjutan";
      } else {
        const linearWeightCost = (chargeable - 5) * Number(rule.per_kg);
        const distanceAssistedCost = 95 * Number(rule.per_kg) + roundToNearest500(geo.estimated_distance_km * 3500);
        extraKgCost = 95 * Number(rule.per_kg);
        distanceSurcharge = Math.max(
          roundToNearest500(geo.estimated_distance_km * 3500),
          linearWeightCost - extraKgCost
        );
        pricingFormulaNote =
          distanceAssistedCost >= linearWeightCost
            ? "Tarif Kargo berat (> 100 kg) berbasis jarak rute"
            : "Tarif Kargo berat (> 100 kg) berbasis berat penuh";
      }
    } else if (rule.service_code === "SDY") {
      // Uniform Rp 200/km surcharge across all SDY zones + extraKgCost so INTRA_DISTRICT < INTRA_CITY < INTER_CITY
      // Keeps 1 kg SDY cleanly between EXP (Rp 14.000) and KRG (Rp 25.000) across all routes <= 45 km (max Rp 22.000)
      if (geo.route_scope === "INTRA_DISTRICT") {
        basePrice = 10000;
        const extraKm = Math.max(0, geo.estimated_distance_km - 5);
        distanceSurcharge = roundToNearest500(extraKm * 200);
        pricingFormulaNote =
          extraKm > 0
            ? `Same Day 1 kecamatan (gratis 5 km pertama, ${geo.estimated_distance_km} km) dan kelebihan berat`
            : "Same Day 1 kecamatan (gratis 5 km pertama) dan kelebihan berat";
      } else if (geo.route_scope === "INTRA_CITY") {
        basePrice = 12000;
        const extraKm = Math.max(0, geo.estimated_distance_km - 5);
        distanceSurcharge = roundToNearest500(extraKm * 200);
        pricingFormulaNote = `Same Day dalam kota (gratis 5 km pertama, ${geo.estimated_distance_km} km) dan kelebihan berat`;
      } else {
        basePrice = 15000;
        const extraKm = Math.max(0, geo.estimated_distance_km - 10);
        distanceSurcharge = roundToNearest500(extraKm * 200);
        pricingFormulaNote = `Same Day aglomerasi (gratis 10 km pertama, ${geo.estimated_distance_km} km) dan kelebihan berat`;
      }
    } else if (geo.route_scope !== "INTER_CITY") {
      // Intra-city discount (15%) for REG and EXP since it stays within one city/regency
      basePrice = roundToNearest500(basePrice * 0.85);
      pricingFormulaNote = "Tarif lokal dalam kota yang sama";
    }

    const shippingCost = basePrice + extraKgCost + distanceSurcharge;
    const insuranceCost =
      useInsurance && declaredValue > 0
        ? Math.max(MIN_INSURANCE_COST, Math.round(declaredValue * Number(rule.insurance_rate)))
        : 0;

    const recommendedVehicle = recommendVehicle({
      chargeableWeightKg: chargeable,
      lengthCm,
      widthCm,
      heightCm,
      serviceCode: rule.service_code,
      packageType: input.package_type,
    });
    const transportModeLabel = describeTransportMode({
      recommendedVehicle,
      routeScope: geo.route_scope,
      serviceCode: rule.service_code,
    });

    const etaMin = Number(rule.eta_min_days);
    const etaMax = Number(rule.eta_max_days);
    let etaLabel =
      etaMin === etaMax
        ? etaMin === 0
          ? "Tiba Hari Ini"
          : `Est. ${etaMin} hari`
        : `Est. ${etaMin}-${etaMax} hari`;
    if (rule.service_code === "SDY") {
      etaLabel = geo.route_scope === "INTER_CITY" ? "Tiba Hari Ini (Maks. 24 jam)" : "Tiba Hari Ini (6-12 jam)";
    }

    return {
      service_code: rule.service_code,
      service_name: rule.service_name,
      actual_weight_kg: Number(weightKg.toFixed(2)),
      volumetric_weight_kg: volumetric,
      chargeable_weight_kg: chargeable,
      max_side_cm: maxSideCm,
      base_price: basePrice,
      extra_kg_cost: extraKgCost,
      distance_surcharge: distanceSurcharge,
      shipping_cost: shippingCost,
      insurance_cost: insuranceCost,
      total_cost: shippingCost + insuranceCost,
      eta_min_days: etaMin,
      eta_max_days: etaMax,
      eta_label: etaLabel,
      route_scope: geo.route_scope,
      route_scope_label: geo.route_scope_label,
      estimated_distance_km: geo.estimated_distance_km,
      recommended_vehicle: recommendedVehicle,
      recommended_vehicle_display: formatVehicleDisplay(recommendedVehicle),
      transport_mode_label: transportModeLabel,
      pricing_formula_note: pricingFormulaNote,
    };
  }
}

export class TariffCalculator {
  constructor(strategy = new StandardTariffStrategy()) {
    this.strategy = strategy;
  }

  quote(rule, input) {
    return this.strategy.calculate(rule, input);
  }
}
