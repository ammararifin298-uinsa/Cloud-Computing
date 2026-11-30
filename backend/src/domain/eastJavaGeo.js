/**
 * Geographic coordinates (lat, lng) for all 38 East Java Cities & Regencies
 * plus deterministic intra-city district distance estimation and smart vehicle selection.
 */

export const CITY_COORDS = [
  { match: "kota surabaya", lat: -7.2575, lng: 112.7521 },
  { match: "sidoarjo", lat: -7.4478, lng: 112.7183 },
  { match: "gresik", lat: -7.1566, lng: 112.6555 },
  { match: "kota mojokerto", lat: -7.4705, lng: 112.4401 },
  { match: "mojokerto", lat: -7.552, lng: 112.4337 },
  { match: "lamongan", lat: -7.1167, lng: 112.4167 },
  { match: "jombang", lat: -7.5468, lng: 112.233 },
  { match: "bangkalan", lat: -7.0455, lng: 112.7351 },
  { match: "kota malang", lat: -7.9666, lng: 112.6326 },
  { match: "malang", lat: -8.1333, lng: 112.5667 },
  { match: "kota batu", lat: -7.8671, lng: 112.5239 },
  { match: "kota pasuruan", lat: -7.6453, lng: 112.9075 },
  { match: "pasuruan", lat: -7.697, lng: 112.838 },
  { match: "kota probolinggo", lat: -7.7543, lng: 113.2159 },
  { match: "probolinggo", lat: -7.813, lng: 113.346 },
  { match: "kota kediri", lat: -7.848, lng: 112.0178 },
  { match: "kediri", lat: -7.8167, lng: 112.1167 },
  { match: "kota blitar", lat: -8.0954, lng: 112.1609 },
  { match: "blitar", lat: -8.131, lng: 112.253 },
  { match: "tulungagung", lat: -8.0657, lng: 111.9024 },
  { match: "nganjuk", lat: -7.6051, lng: 111.9035 },
  { match: "trenggalek", lat: -8.05, lng: 111.7167 },
  { match: "kota madiun", lat: -7.6298, lng: 111.5239 },
  { match: "madiun", lat: -7.565, lng: 111.653 },
  { match: "ngawi", lat: -7.4038, lng: 111.4461 },
  { match: "magetan", lat: -7.6489, lng: 111.3375 },
  { match: "ponorogo", lat: -7.8667, lng: 111.4667 },
  { match: "pacitan", lat: -8.1945, lng: 111.103 },
  { match: "bojonegoro", lat: -7.1502, lng: 111.8817 },
  { match: "tuban", lat: -6.8976, lng: 112.0649 },
  { match: "jember", lat: -8.1845, lng: 113.6681 },
  { match: "lumajang", lat: -8.1335, lng: 113.2246 },
  { match: "banyuwangi", lat: -8.2192, lng: 114.3691 },
  { match: "bondowoso", lat: -7.9135, lng: 113.8215 },
  { match: "situbondo", lat: -7.7063, lng: 114.0098 },
  { match: "sampang", lat: -7.1872, lng: 113.2394 },
  { match: "pamekasan", lat: -7.1568, lng: 113.4746 },
  { match: "sumenep", lat: -7.0083, lng: 113.8586 },
];

export function resolveCityCoord(cityName) {
  const lower = String(cityName || "").trim().toLowerCase();
  const exact = CITY_COORDS.find((c) => lower === c.match);
  if (exact) return exact;
  const partial = CITY_COORDS.find((c) => lower.includes(c.match));
  return partial || { lat: -7.54, lng: 112.45 };
}

export function haversineKm(lat1, lng1, lat2, lng2) {
  const R = 6371;
  const toRad = (d) => (d * Math.PI) / 180;
  const dLat = toRad(lat2 - lat1);
  const dLng = toRad(lng2 - lng1);
  const a =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(toRad(lat1)) * Math.cos(toRad(lat2)) * Math.sin(dLng / 2) ** 2;
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return Number((R * c).toFixed(1));
}

/**
 * Estimate distance (km) & route scope using city + district selections.
 * - Same city & same district -> ~3.0 km (INTRA_DISTRICT)
 * - Same city & different districts -> ~5.5 to 18.0 km deterministic based on district codes/names (INTRA_CITY)
 * - Different cities -> Haversine distance between city centers + small district offset (INTER_CITY)
 */
export function estimateRouteDistance({
  originCityId,
  destCityId,
  originCityName,
  destCityName,
  originDistrictId = null,
  destDistrictId = null,
}) {
  const sameCity = Number(originCityId) === Number(destCityId);
  const origId = originDistrictId ? Number(originDistrictId) : null;
  const destId = destDistrictId ? Number(destDistrictId) : null;

  if (sameCity) {
    if (origId && destId) {
      if (origId === destId) {
        return {
          route_scope: "INTRA_DISTRICT",
          route_scope_label: "Dalam Kecamatan yang Sama",
          estimated_distance_km: 3.0,
        };
      }
      const diff = Math.abs(origId - destId);
      const km = Number(Math.min(18.5, Math.max(5.5, 5.0 + (diff % 14) * 0.95)).toFixed(1));
      return {
        route_scope: "INTRA_CITY",
        route_scope_label: "Antar Kecamatan (Kota yang Sama)",
        estimated_distance_km: km,
      };
    }
    return {
      route_scope: "INTRA_CITY",
      route_scope_label: "Dalam Kota yang Sama",
      estimated_distance_km: 7.5,
    };
  }

  const ROAD_CORRECTION_FACTOR = 1.35; // Koreksi rute jalan darat Jatim (sungai, pegunungan, jalan tol memutar)
  const c1 = resolveCityCoord(originCityName);
  const c2 = resolveCityCoord(destCityName);
  const baseKm = haversineKm(c1.lat, c1.lng, c2.lat, c2.lng) * ROAD_CORRECTION_FACTOR;
  const districtOffset =
    origId && destId ? Number((((origId + destId) % 7) * 0.6).toFixed(1)) : 0;

  return {
    route_scope: "INTER_CITY",
    route_scope_label: "Antar Kota atau Kabupaten",
    estimated_distance_km: Number(Math.max(8, baseKm + districtOffset).toFixed(1)),
  };
}

/**
 * Recommend pickup & delivery vehicle based on weight, max side dimension, volume, service, and package type.
 * Returns internal DB vehicle_type: "Sepeda Motor" | "Mobil Van / Blind Van" | "Pick Up / Box"
 */
export function recommendVehicle({
  chargeableWeightKg,
  lengthCm = 0,
  widthCm = 0,
  heightCm = 0,
  serviceCode = "REG",
  packageType = "Umum",
}) {
  const w = Number(chargeableWeightKg || 1);
  const l = Number(lengthCm || 0);
  const wi = Number(widthCm || 0);
  const h = Number(heightCm || 0);
  const maxSideCm = Math.max(l, wi, h);
  const volCm3 = l * wi * h;
  const svc = String(serviceCode || "").toUpperCase();
  const pkg = String(packageType || "").toLowerCase();

  if (w > 200 || maxSideCm > 150 || volCm3 > 180000) {
    return "Pick Up / Box";
  }
  if (
    w > 20 ||
    maxSideCm > 50 ||
    volCm3 > 45000 ||
    svc === "KRG" ||
    ((pkg.includes("pecah") || pkg.includes("elektronik")) && w > 5)
  ) {
    return "Mobil Van / Blind Van";
  }
  return "Sepeda Motor";
}

export function formatVehicleDisplay(vehicleType) {
  if (vehicleType === "Pick Up / Box") return "Pick Up atau Box";
  if (vehicleType === "Mobil Van / Blind Van") return "Mobil Van atau Blind Van";
  return vehicleType || "Sepeda Motor";
}

export const EAST_JAVA_ISLAND_DISTRICTS = new Set([
  // Pulau Bawean (Kab. Gresik)
  "sangkapura",
  "tambak",
  // Kepulauan Kab. Sumenep
  "arjasa",
  "gayam",
  "giligenting",
  "gili genting",
  "kangayan",
  "masalembu",
  "nonggunong",
  "raas",
  "sapeken",
  "talango",
]);

export function isArchipelagoDistrict(districtName) {
  if (!districtName) return false;
  const norm = String(districtName)
    .toLowerCase()
    .replace(/^kec(\.|amatan)?\s+/i, "")
    .trim();
  return EAST_JAVA_ISLAND_DISTRICTS.has(norm);
}

export function describeTransportMode({ recommendedVehicle, routeScope, serviceCode }) {
  const display = formatVehicleDisplay(recommendedVehicle);
  const svc = String(serviceCode || "").toUpperCase();
  if (routeScope !== "INTER_CITY") {
    return `Pickup dan Antar: ${display}`;
  }
  if (svc === "SDY") {
    return `Pickup dan Antar: ${display} · Lintas Kota: Kurir Ekspres Aglomerasi`;
  }
  return `Pickup dan Antar: ${display} · Lintas Hub: Truk Box Antar Kota`;
}
