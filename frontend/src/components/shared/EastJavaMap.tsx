import React, { useEffect, useRef, useState } from "react";
import * as maplibregl from "maplibre-gl";
import "maplibre-gl/dist/maplibre-gl.css";

export interface CityCoord {
  name: string;
  city: string;
  lat: number;
  lng: number;
  hub?: string;
  tier?: "dc" | "regional" | "local";
}

// Lengkap 38 Kabupaten/Kota Jawa Timur (29 Kabupaten + 9 Kota) sesuai tabel `cities`
export const JATIM_COORDS: CityCoord[] = [
  // Tier 1: DC Utama
  { name: "Kota Surabaya", city: "Surabaya", lat: -7.2575, lng: 112.7521, hub: "DC Rungkut, Surabaya (Gudang Utama)", tier: "dc" },

  // Tier 2: Hub Regional
  { name: "Kota Malang", city: "Malang", lat: -7.9666, lng: 112.6326, hub: "Hub Kurir Malang Kota & Lowokwaru", tier: "regional" },
  { name: "Kota Kediri", city: "Kediri", lat: -7.848, lng: 112.0178, hub: "Hub Regional Kediri", tier: "regional" },
  { name: "Kota Madiun", city: "Madiun", lat: -7.6298, lng: 111.5239, hub: "Hub Regional Madiun", tier: "regional" },
  { name: "Kota Probolinggo", city: "Probolinggo", lat: -7.7543, lng: 113.2159, hub: "Hub Transit Probolinggo", tier: "regional" },
  { name: "Kab. Jember", city: "Jember", lat: -8.1845, lng: 113.6681, hub: "Hub Regional Jember", tier: "regional" },
  { name: "Kab. Bojonegoro", city: "Bojonegoro", lat: -7.1502, lng: 111.8817, hub: "Hub Regional Bojonegoro", tier: "regional" },
  { name: "Kab. Pamekasan", city: "Pamekasan", lat: -7.1568, lng: 113.4746, hub: "Hub Regional Madura, Pamekasan", tier: "regional" },

  // Tier 3: Gerai / Cabang Kabupaten & Kota (30 titik lainnya)
  { name: "Kab. Sidoarjo", city: "Sidoarjo", lat: -7.4478, lng: 112.7183, hub: "Hub Kurir Sidoarjo & Terminal Kargo Juanda", tier: "local" },
  { name: "Kab. Gresik", city: "Gresik", lat: -7.1567, lng: 112.6555, hub: "Hub Industri Gresik", tier: "local" },
  { name: "Kota Mojokerto", city: "Mojokerto", lat: -7.4726, lng: 112.4336, hub: "Loket Mojokerto Kota", tier: "local" },
  { name: "Kab. Mojokerto", city: "Mojokerto", lat: -7.5186, lng: 112.5569, hub: "Hub Cross-Dock Mojokerto (Mojosari)", tier: "local" },
  { name: "Kab. Jombang", city: "Jombang", lat: -7.5468, lng: 112.2331, hub: "Loket Jombang Kota", tier: "local" },
  { name: "Kab. Pasuruan", city: "Pasuruan", lat: -7.6525, lng: 112.695, hub: "Hub Transit Pandaan, Pasuruan", tier: "local" },
  { name: "Kota Pasuruan", city: "Pasuruan", lat: -7.6453, lng: 112.9075, hub: "Gerai Kota Pasuruan", tier: "local" },

  { name: "Kab. Malang", city: "Malang", lat: -7.8936, lng: 112.6658, hub: "Hub Regional Singosari, Kab. Malang", tier: "local" },
  { name: "Kota Batu", city: "Batu", lat: -7.8712, lng: 112.5269, hub: "Gerai Kota Batu", tier: "local" },

  { name: "Kab. Kediri", city: "Kediri", lat: -7.7675, lng: 112.1965, hub: "Gerai Pare, Kab. Kediri", tier: "local" },
  { name: "Kab. Nganjuk", city: "Nganjuk", lat: -7.6051, lng: 111.9036, hub: "Gerai Kab. Nganjuk", tier: "local" },
  { name: "Kota Blitar", city: "Blitar", lat: -8.0955, lng: 112.1609, hub: "Gerai Kota Blitar", tier: "local" },
  { name: "Kab. Blitar", city: "Blitar", lat: -8.1286, lng: 112.2167, hub: "Gerai Kanigoro, Kab. Blitar", tier: "local" },
  { name: "Kab. Tulungagung", city: "Tulungagung", lat: -8.0657, lng: 111.9025, hub: "Gerai Kab. Tulungagung", tier: "local" },
  { name: "Kab. Trenggalek", city: "Trenggalek", lat: -8.05, lng: 111.7167, hub: "Gerai Kab. Trenggalek", tier: "local" },

  { name: "Kab. Madiun", city: "Madiun", lat: -7.5489, lng: 111.6531, hub: "Gerai Caruban, Kab. Madiun", tier: "local" },
  { name: "Kab. Magetan", city: "Magetan", lat: -7.6448, lng: 111.3396, hub: "Gerai Kab. Magetan", tier: "local" },
  { name: "Kab. Ngawi", city: "Ngawi", lat: -7.4042, lng: 111.4464, hub: "Gerai Kab. Ngawi", tier: "local" },
  { name: "Kab. Ponorogo", city: "Ponorogo", lat: -7.8686, lng: 111.462, hub: "Gerai Kab. Ponorogo", tier: "local" },
  { name: "Kab. Pacitan", city: "Pacitan", lat: -8.1944, lng: 111.105, hub: "Gerai Kab. Pacitan", tier: "local" },

  { name: "Kab. Lamongan", city: "Lamongan", lat: -7.1193, lng: 112.4167, hub: "Gerai Kab. Lamongan", tier: "local" },
  { name: "Kab. Tuban", city: "Tuban", lat: -6.8976, lng: 112.0649, hub: "Gerai Kab. Tuban", tier: "local" },

  { name: "Kab. Probolinggo", city: "Probolinggo", lat: -7.7575, lng: 113.4139, hub: "Gerai Kraksaan, Kab. Probolinggo", tier: "local" },
  { name: "Kab. Lumajang", city: "Lumajang", lat: -8.1335, lng: 113.2248, hub: "Gerai Kab. Lumajang", tier: "local" },
  { name: "Kab. Bondowoso", city: "Bondowoso", lat: -7.9135, lng: 113.8214, hub: "Gerai Kab. Bondowoso", tier: "local" },
  { name: "Kab. Situbondo", city: "Situbondo", lat: -7.7063, lng: 114.0098, hub: "Gerai Kab. Situbondo", tier: "local" },
  { name: "Kab. Banyuwangi", city: "Banyuwangi", lat: -8.2192, lng: 114.3691, hub: "Hub Regional Banyuwangi & Kargo Ketapang", tier: "local" },

  { name: "Kab. Bangkalan", city: "Bangkalan", lat: -7.0455, lng: 112.7351, hub: "Gerai Kab. Bangkalan", tier: "local" },
  { name: "Kab. Sampang", city: "Sampang", lat: -7.1872, lng: 113.2494, hub: "Gerai Kab. Sampang", tier: "local" },
  { name: "Kab. Sumenep", city: "Sumenep", lat: -7.0167, lng: 113.8667, hub: "Gerai Kab. Sumenep", tier: "local" },
];

// Enterprise Hub-and-Spoke & Regional Trunk Topology (38/38 Kab/Kota Jatim terhubung)
const ENTERPRISE_TOPOLOGY: Array<[string, string, "trunk" | "feeder"]> = [
  // Jalur Trunk Utama (DC Surabaya <-> Hub Regional)
  ["Kota Surabaya", "Kota Malang", "trunk"],
  ["Kota Surabaya", "Kota Kediri", "trunk"],
  ["Kota Kediri", "Kota Madiun", "trunk"],
  ["Kota Surabaya", "Kota Probolinggo", "trunk"],
  ["Kota Probolinggo", "Kab. Jember", "trunk"],
  ["Kota Surabaya", "Kab. Bojonegoro", "trunk"],
  ["Kota Surabaya", "Kab. Bangkalan", "trunk"],
  ["Kab. Bangkalan", "Kab. Sampang", "trunk"],
  ["Kab. Sampang", "Kab. Pamekasan", "trunk"],

  // Jalur Feeder Surabaya Raya & Sekitarnya
  ["Kota Surabaya", "Kab. Sidoarjo", "feeder"],
  ["Kota Surabaya", "Kab. Gresik", "feeder"],
  ["Kota Surabaya", "Kab. Mojokerto", "feeder"],
  ["Kab. Mojokerto", "Kota Mojokerto", "feeder"],
  ["Kab. Mojokerto", "Kab. Jombang", "feeder"],
  ["Kab. Sidoarjo", "Kab. Pasuruan", "feeder"],
  ["Kab. Pasuruan", "Kota Pasuruan", "feeder"],

  // Jalur Feeder Malang Raya
  ["Kota Malang", "Kab. Malang", "feeder"],
  ["Kota Malang", "Kota Batu", "feeder"],

  // Jalur Feeder Matraman Selatan (Kediri -> Nganjuk, Blitar, Tulungagung, Trenggalek)
  ["Kota Kediri", "Kab. Kediri", "feeder"],
  ["Kota Kediri", "Kab. Nganjuk", "feeder"],
  ["Kota Kediri", "Kota Blitar", "feeder"],
  ["Kota Blitar", "Kab. Blitar", "feeder"],
  ["Kota Kediri", "Kab. Tulungagung", "feeder"],
  ["Kab. Tulungagung", "Kab. Trenggalek", "feeder"],

  // Jalur Feeder Matraman Barat (Madiun -> Magetan, Ngawi, Ponorogo, Pacitan)
  ["Kota Madiun", "Kab. Madiun", "feeder"],
  ["Kota Madiun", "Kab. Magetan", "feeder"],
  ["Kota Madiun", "Kab. Ngawi", "feeder"],
  ["Kota Madiun", "Kab. Ponorogo", "feeder"],
  ["Kab. Ponorogo", "Kab. Pacitan", "feeder"],

  // Jalur Feeder Pantura Barat
  ["Kab. Gresik", "Kab. Lamongan", "feeder"],
  ["Kab. Lamongan", "Kab. Tuban", "feeder"],
  ["Kab. Lamongan", "Kab. Bojonegoro", "feeder"],

  // Jalur Feeder Tapal Kuda
  ["Kota Probolinggo", "Kab. Probolinggo", "feeder"],
  ["Kota Probolinggo", "Kab. Lumajang", "feeder"],
  ["Kab. Jember", "Kab. Bondowoso", "feeder"],
  ["Kab. Bondowoso", "Kab. Situbondo", "feeder"],
  ["Kab. Jember", "Kab. Banyuwangi", "feeder"],

  // Jalur Feeder Madura Timur
  ["Kab. Pamekasan", "Kab. Sumenep", "feeder"],
];

const RASTER_STYLE: maplibregl.StyleSpecification = {
  version: 8,
  sources: {
    osm: {
      type: "raster",
      tiles: ["https://tile.openstreetmap.org/{z}/{x}/{y}.png"],
      tileSize: 160,
      attribution: "&copy; OpenStreetMap contributors",
    },
  },
  layers: [
    {
      id: "osm-tiles",
      type: "raster",
      source: "osm",
      minzoom: 0,
      maxzoom: 19,
    },
  ],
};

function findCoord(query?: string): CityCoord | null {
  if (!query) return null;
  const q = query.toLowerCase();
  return (
    JATIM_COORDS.find((c) => q.includes(c.name.toLowerCase())) ||
    JATIM_COORDS.find((c) => c.hub && q.includes(c.hub.toLowerCase())) ||
    JATIM_COORDS.find((c) => q.includes(c.city.toLowerCase())) ||
    JATIM_COORDS[0]
  );
}

const coordByName = new Map(JATIM_COORDS.map((c) => [c.name, c]));

/**
 * Important: Do NOT set `position: relative` on the outer element passed to
 * `new maplibregl.Marker({ element })`, because `.maplibregl-marker` relies on
 * `position: absolute; top: 0; left: 0;` to stay pinned to `[lng, lat]`.
 */
function createPinElement(color: string, size = 14, pulse = false): HTMLDivElement {
  const outer = document.createElement("div");
  outer.style.width = `${size}px`;
  outer.style.height = `${size}px`;
  outer.style.cursor = "pointer";

  const inner = document.createElement("div");
  inner.style.position = "relative";
  inner.style.width = "100%";
  inner.style.height = "100%";

  if (pulse) {
    const halo = document.createElement("span");
    halo.style.position = "absolute";
    halo.style.inset = "-6px";
    halo.style.borderRadius = "9999px";
    halo.style.background = color;
    halo.style.opacity = "0.32";
    inner.appendChild(halo);
  }

  const dot = document.createElement("span");
  dot.style.display = "block";
  dot.style.width = "100%";
  dot.style.height = "100%";
  dot.style.borderRadius = "9999px";
  dot.style.background = color;
  dot.style.border = "2px solid #ffffff";
  dot.style.boxShadow = "0 2px 6px rgba(15,35,84,0.35)";
  inner.appendChild(dot);

  outer.appendChild(inner);
  return outer;
}

function tierBadge(tier?: "dc" | "regional" | "local") {
  if (tier === "dc") {
    return `<span style="display:inline-block;padding:2px 7px;border-radius:999px;background:#dbeafe;color:#1d4ed8;font-size:10px;font-weight:800;letter-spacing:0.02em;">DC UTAMA</span>`;
  }
  if (tier === "regional") {
    return `<span style="display:inline-block;padding:2px 7px;border-radius:999px;background:#e0f2fe;color:#0369a1;font-size:10px;font-weight:800;letter-spacing:0.02em;">HUB REGIONAL</span>`;
  }
  return `<span style="display:inline-block;padding:2px 7px;border-radius:999px;background:#f1f5f9;color:#475569;font-size:10px;font-weight:700;letter-spacing:0.02em;">GERAI / CABANG</span>`;
}

interface EastJavaMapProps {
  mode?: "network" | "route";
  originCity?: string;
  destCity?: string;
  currentLocation?: string;
  activeStation?: string;
  activeLabel?: string;
  heightClass?: string;
}

export function EastJavaMap({
  mode = "network",
  originCity,
  destCity,
  currentLocation,
  activeStation,
  activeLabel,
  heightClass = "h-[260px] sm:h-[300px]",
}: EastJavaMapProps) {
  const containerRef = useRef<HTMLDivElement | null>(null);
  const mapRef = useRef<maplibregl.Map | null>(null);
  const [mapError, setMapError] = useState<string>("");

  useEffect(() => {
    if (!containerRef.current) return;
    setMapError("");

    if (mapRef.current) {
      mapRef.current.remove();
      mapRef.current = null;
    }

    let map: maplibregl.Map;
    try {
      map = new maplibregl.Map({
        container: containerRef.current,
        style: RASTER_STYLE,
        center: [112.75, -7.6],
        zoom: 7.2,
        pitch: 0,
        scrollZoom: false,
        attributionControl: { compact: true },
      });
    } catch {
      setMapError("Browser tidak mendukung WebGL untuk merender peta.");
      return;
    }
    mapRef.current = map;

    map.addControl(new maplibregl.NavigationControl({ showCompass: false }), "top-right");

    const markers: maplibregl.Marker[] = [];
    const segments: Array<{ from: CityCoord; to: CityCoord; kind: "trunk" | "feeder" | "route" }> = [];

    if (mode === "route" && (originCity || destCity)) {
      const origin = findCoord(originCity) || JATIM_COORDS[0];
      const dest = findCoord(destCity) || JATIM_COORDS[1];
      const current = findCoord(currentLocation) || origin;

      segments.push(
        { from: origin, to: current, kind: "route" },
        { from: current, to: dest, kind: "route" }
      );

      markers.push(
        new maplibregl.Marker({ element: createPinElement("#1d4ed8", 14), anchor: "center" })
          .setLngLat([origin.lng, origin.lat])
          .setPopup(
            new maplibregl.Popup({ offset: 12 }).setHTML(
              `<div style="font-family:Plus Jakarta Sans,sans-serif;font-size:12px;padding-right:24px;"><strong>Asal:</strong> ${originCity || origin.name}</div>`
            )
          )
          .addTo(map)
      );

      const currentMarker = new maplibregl.Marker({
        element: createPinElement("#0ea5e9", 16, true),
        anchor: "center",
      })
        .setLngLat([current.lng, current.lat])
        .setPopup(
          new maplibregl.Popup({ offset: 14 }).setHTML(
            `<div style="font-family:Plus Jakarta Sans,sans-serif;font-size:12px;padding-right:24px;"><strong>Posisi Saat Ini:</strong> ${currentLocation || current.name}</div>`
          )
        )
        .addTo(map);
      currentMarker.togglePopup();
      markers.push(currentMarker);

      markers.push(
        new maplibregl.Marker({ element: createPinElement("#dc2626", 14), anchor: "center" })
          .setLngLat([dest.lng, dest.lat])
          .setPopup(
            new maplibregl.Popup({ offset: 12 }).setHTML(
              `<div style="font-family:Plus Jakarta Sans,sans-serif;font-size:12px;padding-right:24px;"><strong>Tujuan:</strong> ${destCity || dest.name}</div>`
            )
          )
          .addTo(map)
      );

      const bounds = new maplibregl.LngLatBounds();
      bounds.extend([origin.lng, origin.lat]);
      bounds.extend([current.lng, current.lat]);
      bounds.extend([dest.lng, dest.lat]);
      map.fitBounds(bounds, { padding: 48, maxZoom: 11, duration: 0 });
    } else {
      ENTERPRISE_TOPOLOGY.forEach(([fromName, toName, kind]) => {
        const from = coordByName.get(fromName);
        const to = coordByName.get(toName);
        if (from && to) {
          segments.push({ from, to, kind });
        }
      });

      const activeCity = activeStation ? findCoord(activeStation) : null;

      JATIM_COORDS.forEach((city) => {
        const isActiveUserHub = Boolean(activeCity && city.name === activeCity.name);
        const isDc = city.tier === "dc";
        const isRegional = city.tier === "regional";
        const shouldPulse = activeCity ? isActiveUserHub : isDc;
        const color = isActiveUserHub
          ? "#2563eb"
          : isDc
            ? "#1d4ed8"
            : isRegional
              ? "#0284c7"
              : "#64748b";
        const size = isActiveUserHub ? 17 : isDc ? 14 : isRegional ? 11 : 8;

        const marker = new maplibregl.Marker({
          element: createPinElement(color, size, shouldPulse),
          anchor: "center",
        })
          .setLngLat([city.lng, city.lat])
          .setPopup(
            new maplibregl.Popup({ offset: 12, maxWidth: "240px" }).setHTML(
              `<div style="font-family:Plus Jakarta Sans,sans-serif;min-width:170px;">
                <div style="padding-right:26px;">${
                  isActiveUserHub
                    ? `<span style="display:inline-block;padding:2px 7px;border-radius:999px;background:#2563eb;color:#ffffff;font-size:10px;font-weight:800;letter-spacing:0.02em;">PENEMPATAN ANDA</span>`
                    : tierBadge(city.tier)
                }</div>
                <div style="margin-top:5px;font-size:13px;font-weight:800;color:#0f172a;line-height:1.25;">${city.name}</div>
                <div style="margin-top:2px;font-size:11.5px;color:#475569;line-height:1.35;">${
                  isActiveUserHub && (activeLabel || activeStation)
                    ? activeLabel || activeStation
                    : city.hub || "Gerai LacakIn"
                }</div>
              </div>`
            )
          )
          .addTo(map);
        markers.push(marker);
      });

      map.fitBounds(
        [
          [111.0, -8.38],
          [114.55, -6.78],
        ],
        { padding: 24, duration: 0 }
      );
    }

    const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
    svg.setAttribute("aria-hidden", "true");
    svg.style.position = "absolute";
    svg.style.inset = "0";
    svg.style.width = "100%";
    svg.style.height = "100%";
    svg.style.pointerEvents = "none";
    map.getCanvasContainer().appendChild(svg);

    const syncLines = () => {
      const lines = segments
        .map(({ from, to, kind }) => {
          const p1 = map.project([from.lng, from.lat]);
          const p2 = map.project([to.lng, to.lat]);
          if (kind === "route") {
            return `<line x1="${p1.x.toFixed(1)}" y1="${p1.y.toFixed(1)}" x2="${p2.x.toFixed(1)}" y2="${p2.y.toFixed(1)}" stroke="#2563eb" stroke-width="3" stroke-dasharray="7 5" stroke-opacity="0.88" stroke-linecap="round" />`;
          }
          if (kind === "trunk") {
            return `<line x1="${p1.x.toFixed(1)}" y1="${p1.y.toFixed(1)}" x2="${p2.x.toFixed(1)}" y2="${p2.y.toFixed(1)}" stroke="#1d4ed8" stroke-width="2.1" stroke-opacity="0.7" stroke-linecap="round" />`;
          }
          return `<line x1="${p1.x.toFixed(1)}" y1="${p1.y.toFixed(1)}" x2="${p2.x.toFixed(1)}" y2="${p2.y.toFixed(1)}" stroke="#3b82f6" stroke-width="1.5" stroke-dasharray="5 4" stroke-opacity="0.6" stroke-linecap="round" />`;
        })
        .join("");
      svg.innerHTML = lines;
    };

    syncLines();
    map.on("move", syncLines);
    map.on("zoom", syncLines);
    map.on("resize", syncLines);

    const timer = setTimeout(() => {
      map.resize();
      syncLines();
    }, 150);

    return () => {
      clearTimeout(timer);
      map.off("move", syncLines);
      map.off("zoom", syncLines);
      map.off("resize", syncLines);
      svg.remove();
      markers.forEach((m) => m.remove());
      map.remove();
      mapRef.current = null;
    };
  }, [mode, originCity, destCity, currentLocation, activeStation, activeLabel]);

  if (mapError) {
    return (
      <div
        className={`w-full ${heightClass} rounded-2xl border border-slate-200 bg-slate-50 flex items-center justify-center p-4 text-center text-xs font-semibold text-slate-500`}
      >
        {mapError}
      </div>
    );
  }

  return (
    <div className={`relative w-full ${heightClass} rounded-2xl overflow-hidden border border-slate-200 z-0`}>
      <div ref={containerRef} className="w-full h-full" />
      {mode === "network" && (
        <div className="pointer-events-none absolute bottom-2.5 left-2.5 z-[2] flex flex-wrap items-center gap-x-3 gap-y-1 rounded-xl border border-slate-200/90 bg-white/90 px-2.5 py-1.5 text-[10.5px] font-semibold text-slate-700 shadow-xs backdrop-blur-xs">
          <span className="inline-flex items-center gap-1.5">
            <span className="h-2.5 w-2.5 rounded-full bg-[#2563eb] ring-2 ring-blue-200" />
            {activeStation ? "Penempatan Anda" : "DC Utama"}
          </span>
          <span className="inline-flex items-center gap-1.5">
            <span className="h-2.5 w-2.5 rounded-full bg-[#0284c7] ring-2 ring-white" />
            Hub Regional
          </span>
          <span className="inline-flex items-center gap-1.5">
            <span className="h-2 w-2 rounded-full bg-[#64748b] ring-1 ring-white" />
            38 Kab. dan Kota
          </span>
          <span className="inline-flex items-center gap-1.5">
            <span className="h-1 w-3.5 rounded-full bg-[#1d4ed8]" />
            Trunk
          </span>
          <span className="inline-flex items-center gap-1.5">
            <span className="h-0.5 w-3.5 border-t-2 border-dashed border-[#3b82f6]" />
            Lokal
          </span>
        </div>
      )}
    </div>
  );
}
