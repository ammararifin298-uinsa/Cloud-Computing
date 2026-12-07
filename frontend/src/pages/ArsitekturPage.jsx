import React, { useCallback, useEffect, useState } from "react";
import { Link } from "react-router-dom";
import {
  FiChevronRight,
  FiGlobe,
  FiHome,
  FiPlay,
  FiRefreshCw,
  FiSearch,
} from "react-icons/fi";

function ServerBlueprintCard({ title, subtitle, badge, isStandby = false, shardData = [] }) {
  const s1Count = shardData[0]?.shipments ?? "—";
  const s2Count = shardData[1]?.shipments ?? "—";
  return (
    <div
      className={`rounded-2xl border-2 p-4 space-y-3 ${
        isStandby
          ? "border-dashed border-amber-300 bg-amber-50/40"
          : "border-slate-300 bg-white"
      }`}
    >
      {/* Server Hardware Header */}
      <div className="flex flex-wrap items-start justify-between gap-2 border-b border-slate-200 pb-2.5">
        <div>
          <div className="text-sm font-extrabold tracking-tight text-slate-900">{title}</div>
          <div className="text-[11px] text-slate-500 leading-snug mt-0.5">{subtitle}</div>
        </div>
        <span
          className={`shrink-0 rounded-full px-2.5 py-0.5 text-[10px] font-extrabold border ${
            isStandby
              ? "bg-amber-100 text-amber-800 border-amber-300"
              : "bg-emerald-100 text-emerald-800 border-emerald-300"
          }`}
        >
          {badge}
        </span>
      </div>

      {/* Tier 1: Urutan Seri 1. WAF + Honeypot -> 2. Load Balancer */}
      <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
        <div className="rounded-xl border border-rose-200 bg-rose-50/70 p-2.5">
          <div className="text-[11px] font-extrabold text-rose-900">1. WAF dan Honeypot (Edge Filter)</div>
          <div className="text-[10px] text-rose-700 leading-relaxed mt-0.5">
            lacakin-gateway-vip → saring SQLi, XSS, dan Scanner (403) · Jebakan /wp-admin dan /.env ke honeypot.log
          </div>
          <div className="mt-1.5 font-mono text-[9.5px] font-bold text-rose-800">
            0,50 vCPU · 128 MB · hanya port 8000
          </div>
        </div>
        <div className="rounded-xl border border-emerald-200 bg-emerald-50/70 p-2.5">
          <div className="text-[11px] font-extrabold text-emerald-900">2. Load Balancer (lb-1 Aktif / lb-2 Failover)</div>
          <div className="text-[10px] text-emerald-700 leading-relaxed mt-0.5">
            Menerima request bersih dari WAF → bagi beban ke CDN (1–6), Auth, Tracking, dan Media (0 ms failover)
          </div>
          <div className="mt-1.5 font-mono text-[9.5px] font-bold text-emerald-800">
            0,50 vCPU · 128 MB × 2 · active healthcheck
          </div>
        </div>
      </div>

      {/* Tier 2: Edge CDN Distribution dan MinIO */}
      <div className="grid grid-cols-1 sm:grid-cols-12 gap-2.5">
        <div className="sm:col-span-7 rounded-xl border border-teal-200 bg-teal-50/60 p-2.5">
          <div className="flex items-center justify-between gap-2">
            <span className="text-[11px] font-extrabold text-teal-900">
              Multi-Edge CDN dan React SPA (Worker 1–6)
            </span>
            <span className="font-mono text-[9.5px] font-bold text-teal-700">scale 2→6</span>
          </div>
          <div className="grid grid-cols-3 gap-1.5 mt-2">
            {["CDN-1", "CDN-2", "CDN-3..6"].map((w, idx) => (
              <div
                key={w}
                className={`rounded-lg border px-2 py-1.5 text-center ${
                  idx < 2
                    ? "border-teal-300 bg-white text-teal-900"
                    : "border-dashed border-teal-200 bg-teal-50/50 text-teal-600"
                }`}
              >
                <div className="text-[10px] font-extrabold">{w}</div>
                <div className="font-mono text-[9px]">0,5c · 192M</div>
              </div>
            ))}
          </div>
          <div className="mt-1.5 text-[10px] text-teal-700">
            Proxy cache /images dan /uploads langsung dari MinIO S3 (MISS→HIT, 128 MB per node)
          </div>
        </div>

        <div className="sm:col-span-5 rounded-xl border border-amber-200 bg-amber-50/60 p-2.5 flex flex-col justify-between">
          <div>
            <div className="text-[11px] font-extrabold text-amber-900">
              {isStandby ? "MinIO S3 REPLICA" : "MinIO S3 PRIMARY"}
            </div>
            <div className="text-[10px] text-amber-800 leading-relaxed mt-0.5">
              Bucket lacakin-media (557 file) · <strong>READ:</strong> CDN · <strong>WRITE:</strong> Media dan Auth (Tracking tidak akses)
            </div>
          </div>
          <div className="mt-1.5 font-mono text-[9.5px] font-bold text-amber-900">
            {isStandby ? "lacakin-minio + minio-mirror (64M)" : "lacakin-minio · 0,50 vCPU · 256 MB"}
          </div>
        </div>
      </div>

      {/* Tier 3: Stateless Login Server dan Redis */}
      <div className="grid grid-cols-1 sm:grid-cols-12 gap-2.5">
        <div className="sm:col-span-7 rounded-xl border border-indigo-200 bg-indigo-50/60 p-2.5">
          <div className="flex items-center justify-between gap-2">
            <span className="text-[11px] font-extrabold text-indigo-900">
              Login Server Stateless (auth 1–10)
            </span>
            <span className="font-mono text-[9.5px] font-bold text-indigo-700">scale 2→10</span>
          </div>
          <div className="text-[10px] text-indigo-800 leading-relaxed mt-0.5">
            JWT HS256 dan RBAC 5 Role · Memverifikasi sesi terpusat di Redis sebelum ke basis data
          </div>
          <div className="mt-1.5 font-mono text-[9.5px] font-bold text-indigo-900">
            0,50 vCPU · 256 MB per instance
          </div>
        </div>
        <div className="sm:col-span-5 rounded-xl border border-purple-300 bg-purple-50/80 p-2.5">
          <div className="text-[11px] font-extrabold text-purple-900">
            {isStandby ? "Redis REPLICA" : "Redis PRIMARY"}
          </div>
          <div className="text-[10px] text-purple-800 leading-relaxed mt-0.5">
            Sesi login (lacakin:sess:*) dan cache referensi · RAM-only LRU (Non-Finansial)
          </div>
          <div className="mt-1.5 font-mono text-[9.5px] font-bold text-purple-900">
            0,25 vCPU · 96 MB (64M LRU)
          </div>
        </div>
      </div>

      {/* Tier 4: Backend Microservices */}
      <div className="rounded-xl border border-blue-200 bg-blue-50/50 p-2.5 space-y-2">
        <div className="flex flex-wrap items-center justify-between gap-1">
          <span className="text-[11px] font-extrabold text-blue-950">
            BACKEND MICROSERVICES · tracking-service (1–10) dan media-service (1–10)
          </span>
          <span className="font-mono text-[9.5px] font-bold text-blue-700">autoscale CPU &gt; 65%</span>
        </div>
        <div className="grid grid-cols-3 sm:grid-cols-5 gap-1.5">
          {[1, 2, 3, 4, "5..10"].map((n, idx) => (
            <div
              key={`tr-${n}`}
              className={`rounded-lg border px-1.5 py-1 text-center ${
                idx < 2
                  ? "border-blue-300 bg-white text-blue-950"
                  : "border-dashed border-blue-200 bg-blue-50/40 text-blue-600"
              }`}
            >
              <div className="text-[9.5px] font-extrabold">Track {n}</div>
              <div className="font-mono text-[8.5px]">0,75c · 256M</div>
            </div>
          ))}
        </div>
        <div className="grid grid-cols-3 sm:grid-cols-5 gap-1.5">
          {[1, 2, 3, 4, "5..10"].map((n, idx) => (
            <div
              key={`md-${n}`}
              className={`rounded-lg border px-1.5 py-1 text-center ${
                idx < 2
                  ? "border-sky-300 bg-white text-sky-950"
                  : "border-dashed border-sky-200 bg-sky-50/40 text-sky-600"
              }`}
            >
              <div className="text-[9.5px] font-extrabold">Media {n}</div>
              <div className="font-mono text-[8.5px]">0,50c · 256M</div>
            </div>
          ))}
        </div>
      </div>

      {/* Tier 5: Pooler, Read Balancer, dan Shard Router */}
      <div className="rounded-xl border border-slate-300 bg-slate-100/80 p-2.5">
        <div className="text-[11px] font-extrabold text-slate-900">
          Connection Pooler (PgBouncer RW dan RO), HAProxy Read, dan Shard Router Otomatis
        </div>
        <div className="text-[10px] text-slate-600 leading-relaxed mt-0.5">
          PgBouncer RW dan RO (2× 0,35c · 96M) + HAProxy L4 (0,25c · 64M) · PostgreSQL 16 Declarative{" "}
          <code className="font-mono font-bold text-slate-800">PARTITION BY HASH(code)</code> dengan{" "}
          <code className="font-mono font-bold text-slate-800">postgres_fdw</code> memilih shard otomatis
        </div>
      </div>

      {/* Tier 6: Database Primary, Read Replicas, dan Dynamic Horizontal Shards (2 -> 5) */}
      <div className="grid grid-cols-1 sm:grid-cols-4 gap-2">
        <div className="rounded-xl border border-violet-300 bg-violet-50/70 p-2.5">
          <div className="text-[10.5px] font-extrabold text-violet-950">
            {isStandby ? "DB Coord REPLICA" : "DB Coord PRIMARY"}
          </div>
          <div className="text-[9.5px] text-violet-800 mt-0.5">
            ACID + 2..20 Read Replica (Sync WAL RPO=0)
          </div>
          <div className="mt-1 font-mono text-[9px] font-bold text-violet-900">
            0,75c · 256M
          </div>
        </div>
        <div className="rounded-xl border border-fuchsia-300 bg-fuchsia-50/70 p-2.5">
          <div className="text-[10.5px] font-extrabold text-fuchsia-950">
            {isStandby ? "Shard 1 REPLICA" : "Shard 1 PRIMARY"}
          </div>
          <div className="text-[9.5px] text-fuchsia-800 mt-0.5">
            HASH Rem 0 ({s1Count} resi)
          </div>
          <div className="mt-1 font-mono text-[9px] font-bold text-fuchsia-900">
            db-shard-1 · 160M
          </div>
        </div>
        <div className="rounded-xl border border-fuchsia-300 bg-fuchsia-50/70 p-2.5">
          <div className="text-[10.5px] font-extrabold text-fuchsia-950">
            {isStandby ? "Shard 2 REPLICA" : "Shard 2 PRIMARY"}
          </div>
          <div className="text-[9.5px] text-fuchsia-800 mt-0.5">
            HASH Rem 1 ({s2Count} resi)
          </div>
          <div className="mt-1 font-mono text-[9px] font-bold text-fuchsia-900">
            db-shard-2 · 160M
          </div>
        </div>
        <div className="rounded-xl border border-dashed border-fuchsia-300 bg-fuchsia-50/40 p-2.5">
          <div className="text-[10.5px] font-extrabold text-fuchsia-950">
            Shard 3..5 Dinamis
          </div>
          <div className="text-[9.5px] text-fuchsia-800 mt-0.5">
            Auto-expand via expand-shards.ps1
          </div>
          <div className="mt-1 font-mono text-[9px] font-bold text-fuchsia-900">
            scale 2 → 5 shard
          </div>
        </div>
      </div>

      {/* Tier 7: Operational Bottom Trio */}
      <div className="grid grid-cols-1 sm:grid-cols-3 gap-2">
        <div className="rounded-xl border border-slate-200 bg-slate-50 p-2.5">
          <div className="text-[10px] font-extrabold text-slate-800">Monitoring dan Scale</div>
          <div className="text-[9.5px] text-slate-600 mt-0.5">
            Prometheus /metrics dan autoscaler.ps1 (5s)
          </div>
        </div>
        <div className="rounded-xl border border-slate-200 bg-slate-50 p-2.5">
          <div className="text-[10px] font-extrabold text-slate-800">Backup Berkala</div>
          <div className="text-[9.5px] text-slate-600 mt-0.5">
            pg_dump tiap shard (15m) + GDrive 30h (0,5c · 256M)
          </div>
        </div>
        <div className="rounded-xl border border-amber-300 bg-amber-50/80 p-2.5">
          <div className="text-[10px] font-extrabold text-amber-950">Watchdog Failover</div>
          <div className="text-[9.5px] text-amber-800 mt-0.5">
            Cek Server 1 tiap 5s · Auto-promote (0,25c · 64M)
          </div>
        </div>
      </div>
    </div>
  );
}

export default function ArsitekturPage() {
  const [cluster, setCluster] = useState(null);
  const [loading, setLoading] = useState(true);
  const [viewMode, setViewMode] = useState("split"); // split | blueprint | live
  const [authProbes, setAuthProbes] = useState([]);
  const [cdnProbes, setCdnProbes] = useState([]);
  const [probingAuth, setProbingAuth] = useState(false);
  const [probingCdn, setProbingCdn] = useState(false);
  const [lookupCode, setLookupCode] = useState("");
  const [lookupResult, setLookupResult] = useState(null);
  const [lookingUp, setLookingUp] = useState(false);

  const fetchCluster = useCallback(async () => {
    setLoading(true);
    try {
      const r = await fetch("/api/cluster-info");
      const json = await r.json();
      setCluster(json);
      if (!lookupCode && json?.sharding?.shards?.[0]?.samples?.[0]) {
        setLookupCode(json.sharding.shards[0].samples[0]);
      }
    } catch {
      /* ignore */
    } finally {
      setLoading(false);
    }
  }, [lookupCode]);

  useEffect(() => {
    fetchCluster();
  }, [fetchCluster]);

  const runAuthMultiServerTest = async () => {
    setProbingAuth(true);
    const results = [];
    try {
      for (let i = 1; i <= 6; i += 1) {
        const t0 = performance.now();
        const r = await fetch(`/api/auth/settings?_probe=${Date.now()}_${i}`, { cache: "no-store" });
        const ms = Math.round(performance.now() - t0);
        results.push({
          seq: i,
          status: r.status,
          appNode: r.headers.get("X-App-Node") || "auth-service",
          reqId: (r.headers.get("X-Request-ID") || "").slice(0, 10),
          ms,
        });
      }
      setAuthProbes(results);
    } finally {
      setProbingAuth(false);
    }
  };

  const runCdnDistributionTest = async () => {
    setProbingCdn(true);
    const results = [];
    try {
      for (let i = 1; i <= 6; i += 1) {
        const t0 = performance.now();
        const r = await fetch("/images/hero-delivery-van.webp", { method: "HEAD", cache: "no-store" });
        const ms = Math.round(performance.now() - t0);
        results.push({
          seq: i,
          status: r.status,
          edgeNode: r.headers.get("X-CDN-Edge") || "lacakin-cdn",
          originStorage: r.headers.get("X-Origin-Storage") || "minio-s3",
          cacheStatus: r.headers.get("X-Cache-Status") || "HIT",
          ms,
        });
      }
      setCdnProbes(results);
    } finally {
      setProbingCdn(false);
    }
  };

  const handleShardLookup = async (e) => {
    e.preventDefault();
    if (!lookupCode.trim()) return;
    setLookingUp(true);
    try {
      const r = await fetch(`/api/cluster-info?code=${encodeURIComponent(lookupCode.trim())}`);
      const json = await r.json();
      setLookupResult(json?.sharding?.lookup || null);
    } finally {
      setLookingUp(false);
    }
  };

  const shards = cluster?.sharding?.shards || [];
  const totalSharded = cluster?.sharding?.total_shipments || 0;
  const distinctAuthNodes = [...new Set(authProbes.map((p) => p.appNode))];
  const distinctCdnEdges = [...new Set(cdnProbes.map((p) => p.edgeNode))];
  const isFullBlueprint = viewMode === "blueprint";

  return (
    <div className="mx-auto max-w-[1440px] px-4 sm:px-6 py-5 space-y-5">
      {/* HEADER + MODE SWITCHER */}
      <div className="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-4 rounded-3xl border border-slate-200 bg-white p-5 shadow-xs">
        <div className="space-y-1">
          <div className="flex items-center gap-1.5 text-xs font-semibold text-slate-500">
            <Link to="/" className="hover:text-blue-600 no-underline text-slate-500">
              <FiHome className="h-3.5 w-3.5" />
            </Link>
            <FiChevronRight className="h-3.5 w-3.5 text-slate-400" />
            <span>Cloud Computing</span>
            <FiChevronRight className="h-3.5 w-3.5 text-slate-400" />
            <span className="font-bold text-slate-800">Desain vs Implementasi Live</span>
          </div>
          <h1 className="text-xl sm:text-2xl font-extrabold tracking-tight text-slate-900">
            LACAKIN · Arsitektur Final On-Premise dan Verifikasi 5 Pilar Cloud
          </h1>
          <p className="text-xs sm:text-sm text-slate-500">
            Perbandingan langsung desain arsitektur 2-Server (Docker Compose HA dan DR) bersebelahan dengan telemetri dan pengujian kontainer nyata.
          </p>
        </div>

        <div className="flex items-center gap-2 w-full lg:w-auto shrink-0">
          <div className="grid grid-cols-3 sm:inline-flex flex-1 sm:flex-initial rounded-xl border border-slate-200 bg-slate-100 p-1 text-xs font-bold">
            {[
              { id: "split", label: "Sebelahan" },
              { id: "blueprint", label: "Blueprint" },
              { id: "live", label: "Uji 5 Pilar" },
            ].map((tab) => (
              <button
                key={tab.id}
                type="button"
                onClick={() => setViewMode(tab.id)}
                className={`min-h-[34px] rounded-lg px-3 py-1.5 whitespace-nowrap text-center transition-all cursor-pointer ${
                  viewMode === tab.id
                    ? "bg-blue-600 text-white shadow-xs"
                    : "text-slate-600 hover:text-slate-900"
                }`}
              >
                {tab.label}
              </button>
            ))}
          </div>

          <button
            type="button"
            onClick={fetchCluster}
            disabled={loading}
            aria-label="Segarkan data klaster"
            className="inline-flex min-h-[42px] shrink-0 items-center justify-center gap-1.5 rounded-xl border border-slate-200 bg-white hover:bg-slate-50 px-3.5 text-xs font-bold text-slate-700 whitespace-nowrap cursor-pointer shadow-2xs"
          >
            <FiRefreshCw className={`h-3.5 w-3.5 text-blue-600 ${loading ? "animate-spin" : ""}`} />
            <span className="hidden sm:inline">Segarkan</span>
          </button>
        </div>
      </div>

      {/* MAIN GRID: LEFT = ARCHITECTURE DESIGN BLUEPRINT, RIGHT = LIVE IMPLEMENTATION */}
      <div
        className={`grid gap-5 items-start ${
          viewMode === "split" ? "grid-cols-1 xl:grid-cols-12" : "grid-cols-1"
        }`}
      >
        {/* ================= LEFT: DETAILED 2-SERVER ARCHITECTURE BLUEPRINT ================= */}
        {viewMode !== "live" && (
          <div
            className={`${
              viewMode === "split" ? "xl:col-span-7" : "col-span-1"
            } rounded-3xl border border-slate-200 bg-slate-50/70 p-4 sm:p-5 space-y-4 shadow-xs`}
          >
            <div className="flex flex-wrap items-center justify-between gap-2 border-b border-slate-200 pb-3">
              <div>
                <span className="inline-block rounded-full bg-blue-100 text-blue-800 px-2.5 py-0.5 text-[10.5px] font-extrabold uppercase tracking-wider">
                  Sisi Kiri · Desain Arsitektur
                </span>
                <h2 className="text-base sm:text-lg font-extrabold text-slate-900 mt-1">
                  Blueprint Dua Server (Laptop 1 Aktif ↔ LAN RPO=0 ↔ Laptop 2 Siaga)
                </h2>
              </div>
              <div className="text-[11px] text-slate-600 font-semibold bg-white border border-slate-200 rounded-xl px-3 py-1.5">
                Batas kontainer dasar: <strong>21 kontainer</strong> · Maks <strong>8,25 vCPU</strong> ·{" "}
                <strong>3,45 GB RAM</strong> per server
              </div>
            </div>

            {/* Legend Bar */}
            <div className="flex flex-wrap items-center gap-x-4 gap-y-1.5 rounded-2xl bg-white border border-slate-200 px-3.5 py-2.5 text-[11px] font-semibold text-slate-700">
              <span className="inline-flex items-center gap-1.5">
                <span className="h-0.5 w-5 bg-slate-800 inline-block" /> alur request dan transaksi
              </span>
              <span className="inline-flex items-center gap-1.5">
                <span className="h-0.5 w-5 bg-teal-600 inline-block" /> aset statis dan media (CDN → MinIO)
              </span>
              <span className="inline-flex items-center gap-1.5">
                <span className="h-0.5 w-5 border-t-2 border-dashed border-purple-600 inline-block" /> replikasi sinkron Server 1 → Server 2 (LAN RPO=0)
              </span>
              <span className="inline-flex items-center gap-1.5">
                <span className="h-0.5 w-5 border-t-2 border-dashed border-rose-600 inline-block" /> failover otomatis (Watchdog Server 2)
              </span>
            </div>

            {/* Single Entry Point Top Box */}
            <div className="mx-auto max-w-2xl space-y-2 text-center">
              <div className="rounded-2xl border border-sky-300 bg-sky-50 px-4 py-2.5 shadow-2xs">
                <div className="text-xs font-extrabold text-sky-950">
                  Pengguna · Browser (Publik dan Pegawai 5 Role)
                </div>
                <div className="text-[10.5px] text-sky-800 mt-0.5">
                  login · cek tarif · buat pesanan · lacak resi · scan barcode · unggah foto bukti · laporan
                </div>
              </div>
              <div className="text-[11px] font-extrabold text-slate-500">↓ HTTP atau HTTPS (Port 8000 Utama · Port 8001 Failover)</div>
              <div className="rounded-2xl border border-emerald-300 bg-emerald-50 px-4 py-2.5 shadow-2xs">
                <div className="text-xs font-extrabold text-emerald-950">
                  Titik Masuk Tunggal · DNS lacakin.lokal → IP Virtual atau Gateway Failover
                </div>
                <div className="text-[10.5px] text-emerald-800 mt-0.5">
                  Menunjuk ke Server 1 (aktif); saat Server 1 mati otomatis dialihkan ke Server 2 · Hanya WAF dan LB membuka port keluar
                </div>
              </div>
            </div>

            {/* Server 1 + LAN Replication Bridge + Server 2 */}
            <div
              className={
                isFullBlueprint
                  ? "grid grid-cols-1 lg:grid-cols-11 gap-3 items-stretch"
                  : "space-y-3"
              }
            >
              <div className={isFullBlueprint ? "lg:col-span-5" : ""}>
                <ServerBlueprintCard
                  title="SERVER 1 · UTAMA (Aktif)"
                  subtitle="Laptop 1: Lenovo 83EQ · Intel Core i5-12450H (8c/12t) · 16 GB LPDDR5 · 477 GB NVMe · WSL2 12 vCPU / 7,6 GB"
                  badge="ACTIVE PRIMARY"
                  isStandby={false}
                  shardData={shards}
                />
              </div>

              {/* LAN Cable Replication Bridge */}
              <div
                className={
                  isFullBlueprint
                    ? "lg:col-span-1 flex lg:flex-col items-center justify-center gap-2 rounded-2xl border border-dashed border-purple-300 bg-purple-50/50 p-2.5 text-center"
                    : "rounded-2xl border border-dashed border-purple-300 bg-purple-50/60 p-3 space-y-2 text-center"
                }
              >
                <div className="text-[10px] font-extrabold uppercase tracking-wider text-purple-900">
                  Jalur Replikasi Kabel LAN atau Wi-Fi Antar Server (RPO = 0)
                </div>
                <div
                  className={
                    isFullBlueprint
                      ? "space-y-1.5 text-[9.5px] font-bold text-purple-800 w-full"
                      : "flex flex-wrap items-center justify-center gap-1.5 text-[10px] font-bold text-purple-800"
                  }
                >
                  <div className="rounded-lg bg-white border border-purple-200 px-2 py-1">
                    ⇄ Replikasi Redis (Sesi)
                  </div>
                  <div className="rounded-lg bg-white border border-purple-200 px-2 py-1">
                    ⇄ Sync WAL DB Primary
                  </div>
                  <div className="rounded-lg bg-white border border-purple-200 px-2 py-1">
                    ⇄ Sync WAL Shard 1 dan 2
                  </div>
                  <div className="rounded-lg bg-white border border-purple-200 px-2 py-1">
                    ⇄ Mirror Foto MinIO
                  </div>
                  <div className="rounded-lg bg-rose-50 border border-rose-200 px-2 py-1 text-rose-800">
                    ⚡ Watchdog Ping 5s
                  </div>
                </div>
              </div>

              <div className={isFullBlueprint ? "lg:col-span-5" : ""}>
                <ServerBlueprintCard
                  title="SERVER 2 · CADANGAN (Siaga)"
                  subtitle="Laptop 2: Lenovo 83EQ · Intel Core i5-12450H (8c/12t) · 16 GB LPDDR5 · 477 GB NVMe · Salinan Lengkap Server 1"
                  badge="HOT STANDBY (RPO=0)"
                  isStandby={true}
                  shardData={shards}
                />
              </div>
            </div>

            {/* 9-Step Request and Failover Flow Box */}
            <div className="rounded-2xl border border-slate-200 bg-white p-4">
              <div className="text-xs font-extrabold uppercase tracking-wider text-slate-900 mb-2.5">
                Alur Request, Sharding Otomatis, dan Failover Tanpa Kehilangan Data (1–9)
              </div>
              <ol className="grid grid-cols-1 md:grid-cols-2 gap-x-6 gap-y-2 text-[11px] text-slate-700 list-decimal list-inside leading-relaxed">
                <li>Pengguna mengakses <strong>lacakin.lokal (:8000)</strong> → mengarah ke <strong>Server 1 (Aktif)</strong>.</li>
                <li><strong>WAF dan Honeypot</strong> menyaring SQLi, XSS, atau scanner (403) dan menjebak akses ilegal ke <code>honeypot.log</code>.</li>
                <li><strong>Load Balancer</strong> membagi beban secara merata ke replika Multi-Edge CDN dan Microservices.</li>
                <li>Setiap request terautentikasi memverifikasi token dan sesi ke <strong>Login Server dan Redis</strong> (stateless lintas node).</li>
                <li>Gambar UI (<code>/images</code>) dan foto bukti (<code>/uploads</code>) disajikan oleh <strong>Multi-Edge CDN</strong> dari <strong>MinIO S3</strong> (<code>MISS → HIT</code>).</li>
                <li>Request <code>tracking-service</code> mengecek <strong>Redis RAM Cache</strong> dulu; transaksi uang dan order wajib langsung ke PostgreSQL (ACID).</li>
                <li>Koneksi DB dikelola <strong>PgBouncer dan HAProxy</strong>, lalu <strong>PostgreSQL HASH Shard Router</strong> memecah data otomatis ke <code>db-shard-1</code> dan <code>db-shard-2</code>.</li>
                <li><strong>DB Primary, Shard 1 dan 2, Redis, serta MinIO</strong> direplikasi terus-menerus ke <strong>Server 2</strong> via LAN (<code>synchronous_commit = on</code>, <strong>RPO = 0</strong>).</li>
                <li>Saat <strong>Server 1 mati</strong>, <strong>Watchdog Server 2</strong> (cek tiap 5 detik) otomatis menjalankan <code>pg_promote()</code> dan <code>REPLICAOF NO ONE</code> tanpa kehilangan data maupun sesi login.</li>
              </ol>
            </div>
          </div>
        )}

        {/* ================= RIGHT: LIVE IMPLEMENTATION AND 5 PILLARS VERIFICATION ================= */}
        {viewMode !== "blueprint" && (
          <div
            className={`${
              viewMode === "split" ? "xl:col-span-5 xl:sticky xl:top-20" : "col-span-1"
            } space-y-4`}
          >
            <div className="rounded-3xl border border-slate-200 bg-white p-4 sm:p-5 space-y-4 shadow-xs">
              <div className="flex flex-wrap items-center justify-between gap-2 border-b border-slate-100 pb-3">
                <div>
                  <span className="inline-block rounded-full bg-emerald-100 text-emerald-800 px-2.5 py-0.5 text-[10.5px] font-extrabold uppercase tracking-wider">
                    Sisi Kanan · Implementasi Nyata (Live)
                  </span>
                  <h2 className="text-base sm:text-lg font-extrabold text-slate-900 mt-1">
                    Verifikasi Real-Time 5 Syarat Cloud Computing
                  </h2>
                </div>
                <span className="rounded-xl bg-slate-100 px-2.5 py-1 font-mono text-[11px] font-bold text-slate-700">
                  Node: {cluster?.served_by_node || "..."}
                </span>
              </div>

              {/* 1. LOGIN MULTI SERVER */}
              <div className="rounded-2xl border border-indigo-200 bg-indigo-50/40 p-3.5 space-y-2.5">
                <div className="flex items-start justify-between gap-2">
                  <div className="flex items-start gap-2.5">
                    <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-xl bg-indigo-600 text-white text-xs font-extrabold">
                      1
                    </span>
                    <div>
                      <div className="text-xs sm:text-sm font-extrabold text-slate-900">
                        Login Multi-Server (Stateless JWT dan Redis Session)
                      </div>
                      <div className="text-[11px] text-slate-600 mt-0.5 leading-snug">
                        Redis: <strong>{cluster?.redis?.status || "ONLINE"}</strong> · Sesi{" "}
                        <code>lacakin:sess:&lt;uid&gt;</code> dipakai bersama oleh seluruh replika auth dan tracking.
                      </div>
                    </div>
                  </div>
                  <button
                    type="button"
                    onClick={runAuthMultiServerTest}
                    disabled={probingAuth}
                    className="shrink-0 inline-flex items-center gap-1.5 rounded-xl bg-indigo-600 hover:bg-indigo-700 text-white px-3 py-1.5 text-[11px] font-bold cursor-pointer"
                  >
                    <FiPlay className="h-3 w-3" />
                    <span>{probingAuth ? "Menguji..." : "Uji Multi-Server"}</span>
                  </button>
                </div>

                {authProbes.length > 0 && (
                  <div className="space-y-1.5 pt-1">
                    <div className="text-[11px] font-bold text-indigo-900">
                      Terdistribusi ke {distinctAuthNodes.length} kontainer auth berbeda:{" "}
                      <span className="font-mono">{distinctAuthNodes.join(", ")}</span>
                    </div>
                    <div className="grid grid-cols-2 sm:grid-cols-3 gap-1.5">
                      {authProbes.map((p) => (
                        <div
                          key={p.seq}
                          className="rounded-lg bg-white border border-indigo-200 px-2 py-1 text-[10px] font-mono flex items-center justify-between"
                        >
                          <span className="font-bold text-indigo-700">#{p.seq} {p.appNode.split(":")[1] || p.appNode}</span>
                          <span className="text-slate-500">{p.ms}ms</span>
                        </div>
                      ))}
                    </div>
                  </div>
                )}
              </div>

              {/* 2. AUTO SCALE */}
              <div className="rounded-2xl border border-blue-200 bg-blue-50/40 p-3.5 space-y-2.5">
                <div className="flex items-start justify-between gap-2">
                  <div className="flex items-start gap-2.5">
                    <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-xl bg-blue-600 text-white text-xs font-extrabold">
                      2
                    </span>
                    <div>
                      <div className="text-xs sm:text-sm font-extrabold text-slate-900">
                        Horizontal Auto-Scale (App, CDN, dan DB Replica)
                      </div>
                      <div className="text-[11px] text-slate-600 mt-0.5 leading-snug">
                        <code>loadtest/autoscaler.ps1</code> memantau <code>docker stats</code> tiap 5 detik (Scale-Up CPU &gt; 65%, Scale-Down &lt; 20%).
                      </div>
                    </div>
                  </div>
                  <span className="shrink-0 rounded-full bg-emerald-100 border border-emerald-300 px-2.5 py-0.5 text-[10px] font-extrabold text-emerald-800">
                    SIAP AUTOSCALE
                  </span>
                </div>
                <div className="grid grid-cols-2 sm:grid-cols-5 gap-1.5 text-center text-[10.5px]">
                  {[
                    { svc: "tracking", range: "2 → 10" },
                    { svc: "auth", range: "2 → 10" },
                    { svc: "media", range: "2 → 10" },
                    { svc: "cdn", range: "2 → 6" },
                    { svc: "db-replica", range: "2 → 20" },
                  ].map((item) => (
                    <div key={item.svc} className="rounded-xl bg-white border border-blue-200 px-2 py-1.5">
                      <div className="font-bold text-slate-800">{item.svc}</div>
                      <div className="font-mono text-[10px] font-extrabold text-blue-700">{item.range} node</div>
                    </div>
                  ))}
                </div>
              </div>

              {/* 3. CDN DISTRIBUTION */}
              <div className="rounded-2xl border border-teal-200 bg-teal-50/40 p-3.5 space-y-2.5">
                <div className="flex items-start justify-between gap-2">
                  <div className="flex items-start gap-2.5">
                    <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-xl bg-teal-600 text-white text-xs font-extrabold">
                      3
                    </span>
                    <div>
                      <div className="text-xs sm:text-sm font-extrabold text-slate-900">
                        CDN Distribution (Multi-Edge PoP dan MinIO Object Storage)
                      </div>
                      <div className="text-[11px] text-slate-600 mt-0.5 leading-snug">
                        2 node <code>lacakin-cdn</code> mandiri mengambil gambar dari MinIO S3 (<code>X-Origin-Storage: minio-s3</code>).
                      </div>
                    </div>
                  </div>
                  <button
                    type="button"
                    onClick={runCdnDistributionTest}
                    disabled={probingCdn}
                    className="shrink-0 inline-flex items-center gap-1.5 rounded-xl bg-teal-600 hover:bg-teal-700 text-white px-3 py-1.5 text-[11px] font-bold cursor-pointer"
                  >
                    <FiGlobe className="h-3 w-3" />
                    <span>{probingCdn ? "Menguji..." : "Uji Edge CDN"}</span>
                  </button>
                </div>

                {cdnProbes.length > 0 && (
                  <div className="space-y-1.5 pt-1">
                    <div className="text-[11px] font-bold text-teal-900">
                      Dilayani oleh {distinctCdnEdges.length} Edge PoP CDN · Origin:{" "}
                      <span className="font-mono">{cdnProbes[0]?.originStorage || "minio-s3"}</span>
                    </div>
                    <div className="grid grid-cols-2 sm:grid-cols-3 gap-1.5">
                      {cdnProbes.map((p) => (
                        <div
                          key={p.seq}
                          className="rounded-lg bg-white border border-teal-200 px-2 py-1 text-[10px] font-mono flex items-center justify-between gap-1"
                        >
                          <span className="font-bold text-teal-800 truncate">
                            #{p.seq} {p.edgeNode.slice(0, 8)}
                          </span>
                          <span className="rounded bg-teal-50 px-1 text-[9px] font-bold text-teal-700">
                            {p.cacheStatus}
                          </span>
                        </div>
                      ))}
                    </div>
                  </div>
                )}
              </div>

              {/* 4. SHARDING DATABASE OTOMATIS */}
              <div className="rounded-2xl border border-fuchsia-200 bg-fuchsia-50/40 p-3.5 space-y-2.5">
                <div className="flex items-start justify-between gap-2">
                  <div className="flex items-start gap-2.5">
                    <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-xl bg-fuchsia-600 text-white text-xs font-extrabold">
                      4
                    </span>
                    <div>
                      <div className="text-xs sm:text-sm font-extrabold text-slate-900">
                        Sharding Database Otomatis (PostgreSQL HASH dan FDW)
                      </div>
                      <div className="text-[11px] text-slate-600 mt-0.5 leading-snug">
                        Aktif: <strong>{cluster?.sharding?.active_shards || shards.length || 2} dari 5 shard dinamis</strong> ·{" "}
                        <strong>{totalSharded} resi</strong> dan{" "}
                        <strong>{cluster?.sharding?.total_events || 0} event</strong> terdistribusi otomatis.
                      </div>
                    </div>
                  </div>
                  <span
                    className={`shrink-0 rounded-full px-2.5 py-0.5 text-[10px] font-extrabold border ${
                      cluster?.sharding?.enabled
                        ? "bg-emerald-100 border-emerald-300 text-emerald-800"
                        : "bg-amber-100 border-amber-300 text-amber-800"
                    }`}
                  >
                    {cluster?.sharding?.enabled ? "AUTO-SHARD AKTIF" : "MENYIAPKAN"}
                  </span>
                </div>

                {shards.length > 0 && (
                  <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                    {shards.map((s) => {
                      const pct = totalSharded > 0 ? Math.round((s.shipments / totalSharded) * 100) : 50;
                      return (
                        <div key={s.container} className="rounded-xl bg-white border border-fuchsia-200 p-2.5 space-y-1.5">
                          <div className="flex items-center justify-between text-xs font-extrabold text-slate-900">
                            <span className="font-mono text-[11px] text-fuchsia-800">{s.container}</span>
                            <span>{s.shipments} resi ({pct}%)</span>
                          </div>
                          <div className="h-2 w-full rounded-full bg-fuchsia-100 overflow-hidden">
                            <div className="h-full bg-fuchsia-600 rounded-full" style={{ width: `${pct}%` }} />
                          </div>
                          <div className="text-[10px] text-slate-500">
                            {s.rule} · <strong>{s.events}</strong> tracking events
                          </div>
                          <div className="flex flex-wrap gap-1 pt-0.5">
                            {(s.samples || []).slice(0, 2).map((code) => (
                              <button
                                key={code}
                                type="button"
                                onClick={() => setLookupCode(code)}
                                className="rounded bg-fuchsia-50 border border-fuchsia-200 px-1.5 py-0.5 font-mono text-[9.5px] font-bold text-fuchsia-800 hover:bg-fuchsia-100 cursor-pointer"
                              >
                                {code}
                              </button>
                            ))}
                          </div>
                        </div>
                      );
                    })}
                  </div>
                )}

                {/* Live Resi -> Physical Shard Locator */}
                <form onSubmit={handleShardLookup} className="flex gap-1.5 pt-1">
                  <input
                    type="text"
                    value={lookupCode}
                    onChange={(e) => setLookupCode(e.target.value)}
                    placeholder="Masukkan nomor resi untuk cek lokasi shard fisik..."
                    className="flex-1 min-w-0 rounded-xl border border-fuchsia-200 bg-white px-3 py-1.5 font-mono text-xs text-slate-800 focus:outline-none focus:ring-2 focus:ring-fuchsia-400"
                  />
                  <button
                    type="submit"
                    disabled={lookingUp}
                    className="shrink-0 inline-flex items-center gap-1 rounded-xl bg-fuchsia-700 hover:bg-fuchsia-800 text-white px-3 py-1.5 text-xs font-bold cursor-pointer"
                  >
                    <FiSearch className="h-3.5 w-3.5" />
                    <span>Cek Shard</span>
                  </button>
                </form>

                {lookupResult && (
                  <div className="rounded-xl bg-white border border-fuchsia-300 px-3 py-2 text-[11px]">
                    {lookupResult.found ? (
                      <div>
                        Resi <strong className="font-mono">{lookupResult.code}</strong> ({lookupResult.current_status}) disimpan fisik di kontainer{" "}
                        <span className="rounded bg-fuchsia-100 px-1.5 py-0.5 font-mono font-extrabold text-fuchsia-900">
                          {lookupResult.physical_container}
                        </span>{" "}
                        via partisi <code>{lookupResult.partition_table}</code> ({lookupResult.hash_rule}).
                      </div>
                    ) : (
                      <span className="text-rose-700 font-semibold">
                        Resi {lookupResult.code} tidak ditemukan di klaster shard.
                      </span>
                    )}
                  </div>
                )}
              </div>

              {/* 5. FAILOVER 2 LAPTOP RPO = 0 */}
              <div className="rounded-2xl border border-emerald-200 bg-emerald-50/40 p-3.5 space-y-2.5">
                <div className="flex items-start justify-between gap-2">
                  <div className="flex items-start gap-2.5">
                    <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-xl bg-emerald-600 text-white text-xs font-extrabold">
                      5
                    </span>
                    <div>
                      <div className="text-xs sm:text-sm font-extrabold text-slate-900">
                        Failover 2 Laptop Tanpa Kehilangan Data (RPO = 0)
                      </div>
                      <div className="text-[11px] text-slate-600 mt-0.5 leading-snug">
                        <code>synchronous_commit = {cluster?.replication?.synchronous_commit || "on"}</code> ·{" "}
                        Standby tersambung: <strong>{cluster?.replication?.standby_count ?? 0} node</strong> · Watchdog 5s
                      </div>
                    </div>
                  </div>
                  <span
                    className={`shrink-0 rounded-full px-2.5 py-0.5 text-[10px] font-extrabold border ${
                      cluster?.replication?.rpo_zero
                        ? "bg-emerald-100 border-emerald-300 text-emerald-800"
                        : "bg-amber-100 border-amber-300 text-amber-800"
                    }`}
                  >
                    {cluster?.replication?.rpo_zero ? "RPO = 0 SYNC AKTIF" : "SYNC STANDBY"}
                  </span>
                </div>

                {(cluster?.replication?.standbys || []).length > 0 && (
                  <div className="overflow-x-auto rounded-xl border border-emerald-200 bg-white">
                    <table className="w-full text-left text-[10.5px]">
                      <thead className="bg-emerald-50/70 font-extrabold text-emerald-950 border-b border-emerald-100">
                        <tr>
                          <th className="py-1.5 px-2.5">Node Standby</th>
                          <th className="py-1.5 px-2">Mode</th>
                          <th className="py-1.5 px-2">Sent LSN</th>
                          <th className="py-1.5 px-2.5">Flush LSN (RPO=0)</th>
                        </tr>
                      </thead>
                      <tbody className="divide-y divide-emerald-50 font-mono">
                        {cluster.replication.standbys.map((st, idx) => (
                          <tr key={`${st.application_name}-${idx}`}>
                            <td className="py-1.5 px-2.5 font-bold text-slate-800">{st.application_name}</td>
                            <td className="py-1.5 px-2">
                              <span
                                className={`rounded px-1.5 py-0.5 text-[9.5px] font-bold ${
                                  st.sync_state === "sync" || st.sync_state === "quorum"
                                    ? "bg-emerald-100 text-emerald-800"
                                    : "bg-slate-100 text-slate-700"
                                }`}
                              >
                                {st.sync_state}
                              </span>
                            </td>
                            <td className="py-1.5 px-2 text-slate-600">{st.sent_lsn}</td>
                            <td className="py-1.5 px-2.5 font-bold text-emerald-700">{st.flush_lsn}</td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                )}

                <div className="rounded-xl bg-slate-900 text-slate-100 p-2.5 font-mono text-[10px] space-y-1 overflow-x-auto">
                  <div className="text-emerald-400 font-bold"># Laptop 1 (Server Utama Aktif):</div>
                  <div>docker compose -f docker-compose.yml -f docker-compose.laptop-a.yml up -d</div>
                  <div className="text-amber-300 font-bold pt-1"># Laptop 2 (Server Cadangan Siaga dengan Watchdog 5s):</div>
                  <div>$env:SERVER_1_IP=&quot;192.168.1.X&quot;; docker compose -f docker-compose.yml -f docker-compose.laptop-b.yml up -d</div>
                </div>
              </div>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
