import React, { useCallback, useEffect, useRef, useState } from "react";
import { Link, useSearchParams } from "react-router-dom";
import { EastJavaMap } from "@/components/shared/EastJavaMap";
import { motion } from "motion/react";
import {
  FiArrowRight,
  FiBox,
  FiCalendar,
  FiCamera,
  FiCheck,
  FiClock,
  FiCopy,
  FiCreditCard,
  FiGlobe,
  FiLayers,
  FiMapPin,
  FiMaximize,
  FiPackage,
  FiSearch,
  FiShield,
  FiSliders,
  FiTruck,
  FiX,
  FiZap,
} from "react-icons/fi";
import BarcodeScanner from "../components/BarcodeScanner.jsx";
import { ResponsiveSlider } from "@/components/shared/ResponsiveSlider";
import { ResiBarcode } from "@/components/shared/ResiBarcode";
import { DummyPaymentModal, usePaymentCountdown } from "@/components/shared/DummyPaymentModal";
import StatusBadge from "../components/StatusBadge.jsx";
import { useAuth } from "../context/AuthContext.jsx";
import { apiFetch, formatDateTime, STATUS_LABEL } from "../lib/api.js";

function HeroTruckArt() {
  return (
    <svg viewBox="0 0 280 145" className="hidden lg:block w-[265px] h-auto shrink-0 drop-shadow-xl" aria-hidden="true">
      <ellipse cx="140" cy="130" rx="115" ry="9" fill="rgba(6,20,56,0.35)" />
      <g transform="translate(24, 14)">
        <path d="M16 0C7.2 0 0 7.2 0 16c0 11 16 26 16 26s16-15 16-26C32 7.2 24.8 0 16 0z" fill="#ffffff" />
        <circle cx="16" cy="15" r="6" fill="#2563eb" />
      </g>
      <rect x="78" y="34" width="124" height="72" rx="11" fill="#f8fafc" />
      <rect x="88" y="44" width="104" height="48" rx="7" fill="#eaf3fe" />
      <text x="140" y="74" textAnchor="middle" fill="#0b72d9" fontWeight="800" fontSize="17" fontFamily="Plus Jakarta Sans, sans-serif">
        LacakIn
      </text>
      <path d="M80 50 L44 50 Q32 50 28 63 L18 88 Q16 96 24 104 L80 104 Z" fill="#e2e8f0" />
      <path d="M74 58 L48 58 Q40 58 37 67 L30 82 L74 82 Z" fill="#1e3a8a" />
      <rect x="20" y="90" width="9" height="6" rx="2" fill="#facc15" />
      <circle cx="54" cy="108" r="15" fill="#1e293b" />
      <circle cx="54" cy="108" r="6.5" fill="#cbd5e1" />
      <circle cx="166" cy="108" r="15" fill="#1e293b" />
      <circle cx="166" cy="108" r="6.5" fill="#cbd5e1" />
      <g transform="translate(198, 84)">
        <rect x="0" y="10" width="30" height="26" rx="3" fill="#d99a5b" stroke="#b5783d" strokeWidth="1.5" />
        <line x1="15" y1="10" x2="15" y2="36" stroke="#b5783d" strokeWidth="1.5" />
        <rect x="26" y="0" width="34" height="36" rx="3" fill="#e5ac70" stroke="#b5783d" strokeWidth="1.5" />
        <line x1="43" y1="0" x2="43" y2="36" stroke="#b5783d" strokeWidth="1.5" />
      </g>
    </svg>
  );
}

export default function LacakPage() {
  const { showToast } = useAuth();
  const [searchParams, setSearchParams] = useSearchParams();
  const initialCode = (searchParams.get("code") || "").trim().toUpperCase();
  const inputRef = useRef(null);

  const [code, setCode] = useState(initialCode);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [result, setResult] = useState(null);
  const [pendingVerify, setPendingVerify] = useState(null);
  const [phoneLast4, setPhoneLast4] = useState("");
  const [verifyError, setVerifyError] = useState("");
  const [scannerOpen, setScannerOpen] = useState(false);
  const [activePhoto, setActivePhoto] = useState(null);

  const performTrack = useCallback(async (targetCode, last4 = "") => {
    const clean = String(targetCode || "").trim().toUpperCase();
    if (!clean) {
      setError("Masukkan nomor resi terlebih dahulu.");
      return;
    }
    const cleanLast4 = String(last4 || "").replace(/\D/g, "").slice(0, 4);
    setLoading(true);
    setError("");
    setVerifyError("");
    if (!cleanLast4) {
      setResult(null);
      setPendingVerify(null);
    }
    try {
      const qs = cleanLast4 ? `?phone_last4=${encodeURIComponent(cleanLast4)}` : "";
      const data = await apiFetch(`/api/shipments/${encodeURIComponent(clean)}/events${qs}`);
      if (data?.requires_verification) {
        setResult(null);
        setPendingVerify(data);
        setPhoneLast4("");
      } else {
        setPendingVerify(null);
        setResult(data);
      }
    } catch (err) {
      if (cleanLast4) {
        setVerifyError(err.message || "4 digit terakhir nomor HP tidak cocok.");
      } else {
        setError(err.message || "Nomor resi tidak ditemukan.");
      }
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    if (initialCode) {
      setCode(initialCode);
      performTrack(initialCode);
    }
  }, [initialCode, performTrack]);

  const handleSubmit = (e) => {
    e.preventDefault();
    const clean = code.trim().toUpperCase();
    if (!clean) {
      setError("Masukkan nomor resi yang ingin dilacak.");
      return;
    }
    setSearchParams({ code: clean });
    performTrack(clean);
  };

  const handleVerifySubmit = (e) => {
    e.preventDefault();
    const cleanLast4 = phoneLast4.replace(/\D/g, "");
    if (cleanLast4.length !== 4) {
      setVerifyError("Masukkan tepat 4 digit terakhir nomor HP pengirim atau penerima.");
      return;
    }
    if (!pendingVerify?.code) return;
    performTrack(pendingVerify.code, cleanLast4);
  };

  const handleDetected = (scanned) => {
    setCode(scanned);
    setSearchParams({ code: scanned });
    performTrack(scanned);
  };

  const copyResi = (text) => {
    navigator.clipboard?.writeText(text).then(() => showToast("Nomor resi disalin", "info"));
  };
  const [payModalOpen, setPayModalOpen] = useState(false);
  const [payTab, setPayTab] = useState("qris");

  const isTrackedUnpaid = Boolean(
    result?.shipment &&
    result.shipment.payment_status === "UNPAID" &&
    result.shipment.current_status === "BOOKED"
  );
  const { mmss: trackedCountdownMmss, expired: trackedPaymentExpired } = usePaymentCountdown(
    result?.shipment?.code,
    result?.shipment?.updated_at,
    isTrackedUnpaid
  );

  useEffect(() => {
    if (!isTrackedUnpaid || !trackedPaymentExpired || !result?.shipment?.code) return;
    let active = true;
    apiFetch(`/api/orders/${encodeURIComponent(result.shipment.code)}/expire`, {
      method: "POST",
    })
      .catch(() => { })
      .finally(() => {
        if (!active) return;
        setPayModalOpen(false);
        showToast("Batas pembayaran 15 menit berakhir. Pesanan otomatis dibatalkan dan tidak dipickup.", "error");
        performTrack(result.shipment.code);
      });
    return () => {
      active = false;
    };
  }, [isTrackedUnpaid, trackedPaymentExpired, result?.shipment?.code, performTrack, showToast]);

  return (
    <motion.div
      initial={{ opacity: 0, y: 10 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.3 }}
      className="space-y-6"
    >
      {/* HERO BANNER WITH TABBED SEARCH BOX */}
      <section className="relative overflow-hidden rounded-3xl bg-gradient-to-br from-[#0b225d] via-[#133e9c] to-[#2470e8] px-6 py-8 sm:px-9 sm:py-10 text-white shadow-xl shadow-blue-950/15">
        <div className="flex flex-col lg:flex-row items-start lg:items-center justify-between gap-7">
          {/* Left Copy */}
          <div className="max-w-md space-y-3">
            <span className="inline-flex items-center gap-1.5 rounded-full bg-white/15 border border-white/20 px-3 py-1 text-xs font-bold text-sky-200">
              <FiMapPin className="h-3.5 w-3.5" />
              Tracking Online Jawa Timur
            </span>
            <h1 className="text-2xl sm:text-4xl font-extrabold leading-tight tracking-tight">
              Lacak Paket Anda <br />
              Secara <span className="text-sky-300">Langsung</span>
            </h1>
            <p className="text-sm text-blue-100 leading-relaxed">
              Pantau status pengiriman, posisi paket di setiap gerai, dan dokumentasi serah terima secara cepat dan akurat.
            </p>
            <div className="flex flex-wrap gap-4 pt-2 text-xs font-semibold text-blue-100">
              <span className="inline-flex items-center gap-1.5">
                <FiZap className="h-4 w-4 text-sky-300" /> Update Langsung
              </span>
              <span className="inline-flex items-center gap-1.5">
                <FiShield className="h-4 w-4 text-sky-300" /> Aman dan Terpercaya
              </span>
              <span className="inline-flex items-center gap-1.5">
                <FiGlobe className="h-4 w-4 text-sky-300" /> 38 Kab/Kota Jatim
              </span>
            </div>
          </div>

          {/* Center Floating Search Widget */}
          <div className="w-full lg:max-w-[490px] z-10">
            <form
              onSubmit={handleSubmit}
              className="rounded-2xl bg-white p-4 shadow-2xl shadow-blue-950/25 space-y-2.5"
            >
              <div className="flex flex-col sm:flex-row gap-2">
                <div className="relative flex-1">
                  <FiPackage className="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-blue-600" />
                  <input
                    ref={inputRef}
                    type="text"
                    value={code}
                    onChange={(e) => setCode(e.target.value.toUpperCase())}
                    placeholder="Masukkan nomor resi pengiriman Anda"
                    autoComplete="off"
                    className="h-11 w-full rounded-xl border border-slate-200 bg-slate-50 pl-10 pr-3 mono text-sm font-bold text-slate-900 placeholder:font-sans placeholder:font-medium placeholder:text-slate-400 focus:border-blue-500 focus:bg-white focus:outline-none focus:ring-2 focus:ring-blue-500/20"
                  />
                </div>

                <div className="flex gap-2">
                  <button
                    type="button"
                    onClick={() => setScannerOpen(true)}
                    title="Pindai Barcode Kamera"
                    className="inline-flex h-11 items-center justify-center gap-1.5 rounded-xl border border-slate-200 bg-slate-50 px-3.5 text-xs font-bold text-slate-700 hover:bg-slate-100 cursor-pointer"
                  >
                    <FiMaximize className="h-4 w-4 text-blue-600" />
                    <span className="sm:hidden">Pindai</span>
                  </button>
                  <button
                    type="submit"
                    disabled={loading}
                    className="inline-flex h-11 flex-1 sm:flex-none items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-[#1d5bd6] to-[#0b68d9] px-5 text-sm font-extrabold text-white shadow-sm hover:opacity-95 cursor-pointer disabled:opacity-60"
                  >
                    <FiSearch className="h-4 w-4" />
                    {loading ? "Mencari..." : "Lacak"}
                  </button>
                </div>
              </div>
              <div className="text-[11.5px] text-slate-400 font-medium">
                Ketik nomor resi atau tekan ikon pemindai untuk membaca barcode langsung dari kamera.
              </div>
            </form>
          </div>

          <div className="hidden lg:block w-[290px] shrink-0">
            <div className="overflow-hidden rounded-2xl border border-white/25 bg-white/10 p-1.5 backdrop-blur-md shadow-2xl">
              <img
                src={
                  result?.shipment?.current_status === "SELESAI"
                    ? "/images/lacak-celebration.webp"
                    : "/images/lacak-home.webp"
                }
                alt="Lacak Paket LacakIn"
                className="aspect-[3/2] w-full rounded-xl object-cover"
              />
            </div>
          </div>
        </div>
      </section>

      {error && (
        <div
          role="alert"
          className="rounded-2xl border border-rose-200 bg-rose-50 px-5 py-4 text-sm font-bold text-rose-700"
        >
          {error}
        </div>
      )}

      {/* VERIFICATION GATE (4 DIGIT TERAKHIR HP PENGIRIM ATAU PENERIMA) */}
      {pendingVerify && !result && (
        <section className="w-full rounded-3xl border border-blue-200/90 bg-white p-5 sm:p-7 shadow-sm">
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            {/* Kiri: Ringkasan Resi & Perlindungan Privasi */}
            <div className="lg:col-span-6 space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-3">
                <div className="flex items-center gap-3">
                  <div className="grid h-12 w-12 shrink-0 place-items-center rounded-2xl bg-blue-50 text-blue-700 border border-blue-100">
                    <FiShield className="h-5 w-5" />
                  </div>
                  <div>
                    <div className="text-[11px] font-bold uppercase tracking-wider text-blue-600">
                      Verifikasi Keamanan Pelacakan
                    </div>
                    <div className="font-mono text-base sm:text-lg font-extrabold text-slate-900">
                      {pendingVerify.code}
                    </div>
                  </div>
                </div>
                <StatusBadge status={pendingVerify.current_status} />
              </div>

              <div className="grid grid-cols-2 gap-3">
                <div className="rounded-2xl border border-slate-200/80 bg-slate-50/70 px-4 py-3">
                  <div className="text-[11px] font-semibold text-slate-500">Rute Pengiriman</div>
                  <div className="mt-0.5 text-xs sm:text-sm font-extrabold text-slate-900">
                    {pendingVerify.origin_city || "-"} → {pendingVerify.dest_city || "-"}
                  </div>
                </div>
                <div className="rounded-2xl border border-slate-200/80 bg-slate-50/70 px-4 py-3">
                  <div className="text-[11px] font-semibold text-slate-500">Jenis Layanan</div>
                  <div className="mt-0.5 text-xs sm:text-sm font-extrabold text-slate-900">
                    {pendingVerify.service_code || "REG"}
                  </div>
                </div>
              </div>

              <p className="text-xs text-slate-500 leading-relaxed">
                Sesuai kebijakan perlindungan data pribadi (UU PDP), riwayat perjalanan lengkap dan foto bukti pengiriman hanya dapat dibuka setelah verifikasi 4 digit terakhir nomor HP pengirim atau penerima.
              </p>
            </div>

            {/* Kanan: Panel Input 4 Digit Verifikasi */}
            <div className="lg:col-span-6 rounded-2xl border border-slate-200/80 bg-slate-50/70 p-5 space-y-4">
              <div className="space-y-1">
                <div className="text-sm font-extrabold text-slate-900">
                  Masukkan 4 Digit Terakhir Nomor HP
                </div>
                <p className="text-xs text-slate-600 leading-relaxed">
                  {pendingVerify.verification_hint ||
                    "Masukkan 4 digit terakhir nomor HP pengirim atau penerima untuk membuka detail pelacakan dan foto bukti."}
                </p>
              </div>

              {verifyError && (
                <div
                  role="alert"
                  className="rounded-xl border border-rose-200 bg-rose-50 px-4 py-2.5 text-xs font-bold text-rose-700"
                >
                  {verifyError}
                </div>
              )}

              <form onSubmit={handleVerifySubmit} className="flex flex-col sm:flex-row items-stretch sm:items-center gap-3">
                <input
                  type="text"
                  inputMode="numeric"
                  maxLength={4}
                  autoFocus
                  value={phoneLast4}
                  onChange={(e) => {
                    setVerifyError("");
                    setPhoneLast4(e.target.value.replace(/\D/g, "").slice(0, 4));
                  }}
                  placeholder="••••"
                  aria-label="4 digit terakhir nomor HP"
                  className="h-12 w-full sm:w-40 rounded-xl border border-slate-300 bg-white px-4 text-center font-mono text-lg font-extrabold tracking-[0.4em] text-slate-900 focus:border-blue-500 focus:outline-none focus:ring-2 focus:ring-blue-500/20"
                />
                <button
                  type="submit"
                  disabled={loading || phoneLast4.length < 4}
                  className="inline-flex h-12 flex-1 items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-[#1d5bd6] to-[#0b68d9] px-5 text-sm font-extrabold text-white shadow-sm hover:opacity-95 cursor-pointer disabled:opacity-50 disabled:cursor-not-allowed whitespace-nowrap"
                >
                  <FiShield className="h-4 w-4 shrink-0" />
                  <span>{loading ? "Memverifikasi..." : "Verifikasi dan Lihat Detail"}</span>
                </button>
              </form>
            </div>
          </div>
        </section>
      )}

      {/* RESULT CARD (3-COLUMN) OR SERVICE CAROUSEL */}
      {result ? (
        <section className="rounded-3xl border border-slate-200/80 bg-white p-5 sm:p-7 shadow-sm space-y-6">
          <div className="flex items-center gap-3 pb-4 border-b border-slate-100">
            <div className="grid h-11 w-11 shrink-0 place-items-center rounded-2xl bg-blue-50 text-blue-600">
              <FiBox className="h-5 w-5" />
            </div>
            <div>
              <h2 className="text-lg font-extrabold text-slate-900">Hasil Pelacakan Resi</h2>
              <p className="text-xs text-slate-500">Informasi status terkini dan riwayat perjalanan paket Anda.</p>
            </div>
          </div>

          <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
            {/* LEFT 3 COLS: Dark Blue Resi Card + Spec Table + Barcode */}
            <div className="lg:col-span-3 space-y-4">
              <div className="rounded-2xl bg-gradient-to-br from-[#0e2a6b] to-[#1746a8] p-4 text-white shadow-md">
                <div className="text-[11px] font-semibold text-blue-200 uppercase tracking-wide">Nomor Resi</div>
                <div className="mt-1 flex items-center justify-between gap-2">
                  <span className="mono text-lg font-extrabold tracking-tight truncate">{result.shipment.code}</span>
                  <button
                    type="button"
                    onClick={() => copyResi(result.shipment.code)}
                    title="Salin nomor resi"
                    className="inline-flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-white/15 hover:bg-white/25 text-white cursor-pointer"
                  >
                    <FiCopy className="h-3.5 w-3.5" />
                  </button>
                </div>
                <div className="mt-3">
                  <StatusBadge status={result.shipment.current_status} />
                </div>
              </div>

              <div className="rounded-2xl border border-slate-200/80 bg-slate-50/70 p-4 divide-y divide-slate-200/60 text-xs">
                <div className="flex justify-between py-2">
                  <span className="text-slate-500 font-semibold">Layanan</span>
                  <strong className="text-slate-800">{result.shipment.service_name || result.shipment.service_code || "Reguler"}</strong>
                </div>
                {result.shipment.package_type && (
                  <div className="flex justify-between py-2">
                    <span className="text-slate-500 font-semibold">Jenis Paket</span>
                    <strong className="text-slate-800">{result.shipment.package_type}</strong>
                  </div>
                )}
                {result.shipment.chargeable_weight_kg && (
                  <div className="flex justify-between py-2">
                    <span className="text-slate-500 font-semibold">Berat Tercatat</span>
                    <strong className="text-slate-800">{result.shipment.chargeable_weight_kg} kg</strong>
                  </div>
                )}
                <div className="flex items-start justify-between gap-3 py-2">
                  <span className="text-slate-500 font-semibold shrink-0">Lokasi Akhir</span>
                  <strong className="text-slate-800 text-right leading-snug">{result.shipment.current_location}</strong>
                </div>
              </div>

              <div className="text-center">
                <ResiBarcode
                  code={result.shipment.code}
                  originCity={result.shipment.origin_city}
                  destCity={result.shipment.dest_city}
                  serviceCode={result.shipment.service_code}
                  packageType={result.shipment.package_type}
                  senderName={result.shipment.sender_name}
                  senderPhone={result.shipment.sender_phone}
                  senderAddress={result.shipment.sender_address}
                  receiverName={result.shipment.receiver_name}
                  receiverPhone={result.shipment.receiver_phone}
                  receiverAddress={result.shipment.receiver_address}
                  weightKg={result.shipment.chargeable_weight_kg}
                  totalCost={result.shipment.total_cost}
                  paymentStatus={result.shipment.payment_status}
                  channel={result.shipment.channel}
                  createdAt={result.shipment.updated_at}
                  proofUrl={result.proofs?.[0]?.url}
                  showPrint
                />
              </div>

              <div className="rounded-2xl border border-slate-200/80 bg-slate-50/70 p-4 space-y-2.5 text-xs">
                <div className="flex items-center gap-2 font-extrabold text-slate-900">
                  <FiShield className="h-4 w-4 text-blue-600" />
                  Rincian Kanal dan Jaminan
                </div>
                <div className="divide-y divide-slate-200/60">
                  <div className="flex items-start justify-between gap-4 py-2">
                    <span className="text-slate-500 shrink-0">Kanal Pesanan</span>
                    <strong className="text-slate-800 text-right leading-snug">
                      {result.shipment.channel === "ONLINE" ? "Online (Penjemputan Kurir)" : "Loket (Drop-off Gerai)"}
                    </strong>
                  </div>
                  <div className="flex items-start justify-between gap-4 py-2">
                    <span className="text-slate-500 shrink-0">Status Penjemputan</span>
                    <strong className="text-slate-800 text-right leading-snug">
                      {result.shipment.current_status === "BATAL"
                        ? "Dibatalkan (Tidak Dipickup)"
                        : result.shipment.current_status === "BOOKED" && result.shipment.payment_status === "UNPAID"
                          ? "Menunggu Pembayaran Online"
                          : result.shipment.current_status === "BOOKED"
                            ? "Menunggu Penjemputan Kurir"
                            : result.shipment.current_status === "DIPICKUP"
                              ? "Sudah Dijemput Kurir Menuju Gerai"
                              : "Telah Diterima di Gerai Asal"}
                    </strong>
                  </div>
                  <div className="flex items-start justify-between gap-4 py-2">
                    <span className="text-slate-500 shrink-0">Status Pembayaran</span>
                    <strong className="text-slate-800 text-right leading-snug">
                      {result.shipment.current_status === "BATAL" && result.shipment.payment_status === "UNPAID"
                        ? result.shipment.channel === "ONLINE"
                          ? "Kedaluwarsa (Pesanan Batal)"
                          : "Dibatalkan (Belum Dibayar)"
                        : result.shipment.payment_status === "PAID"
                          ? "Pembayaran Lunas"
                          : result.shipment.payment_status === "COD"
                            ? "COD (Bayar Tunai oleh Penerima)"
                            : result.shipment.channel === "ONLINE"
                              ? "Menunggu Pembayaran Online"
                              : "Belum Lunas di Loket"}
                    </strong>
                  </div>
                  <div className="flex items-start justify-between gap-4 py-2">
                    <span className="text-slate-500 shrink-0">Cakupan Wilayah</span>
                    <strong className="text-slate-800 text-right leading-snug">
                      38 Kabupaten dan Kota Jawa Timur
                    </strong>
                  </div>
                </div>
              </div>

              {/* Foto Bukti Terkini Status Paket (Mengisi kolom kiri dengan proporsional) */}
              <div className="rounded-2xl border border-slate-200/80 bg-white p-4 space-y-3">
                <div className="flex items-center justify-between gap-2">
                  <div className="flex items-center gap-2 text-xs font-extrabold text-slate-900">
                    <FiCamera className="h-4 w-4 text-blue-600" />
                    Foto Bukti Terkini
                  </div>
                  {result.proofs?.length > 0 && (
                    <span className="rounded-full bg-emerald-50 px-2 py-0.5 text-[10px] font-bold text-emerald-700">
                      {result.proofs.length} Foto
                    </span>
                  )}
                </div>

                {result.proofs?.length > 0 ? (
                  <div className="space-y-3">
                    {(() => {
                      const eventsList = result.events || [];
                      const buildProofMeta = (p, forcedEv = null) => {
                        const ev =
                          forcedEv ||
                          eventsList.find((e) => Number(e.id) === Number(p.event_id)) ||
                          null;
                        const st = ev?.status || "";
                        return {
                          ...p,
                          status: st,
                          label: STATUS_LABEL[st] || "Bukti Checkpoint",
                          location: ev?.location || result.shipment.current_location || "-",
                          notes: ev?.notes || "",
                          timestamp: ev?.recorded_at || p.taken_at || result.shipment.updated_at,
                          courier:
                            ev?.actor_name ||
                            result.assigned_courier?.full_name ||
                            "Petugas LacakIn",
                          resi: result.shipment.code,
                        };
                      };

                      // Sort newest event first so the hero photo matches the latest checkpoint
                      const enrichedProofs = result.proofs
                        .map((p) => buildProofMeta(p))
                        .sort((a, b) => new Date(b.timestamp || 0) - new Date(a.timestamp || 0));

                      const hero = enrichedProofs[0];
                      const others = enrichedProofs.slice(1);

                      return (
                        <>
                          <div className="rounded-2xl border border-slate-200 bg-slate-50/70 overflow-hidden shadow-2xs">
                            <button
                              type="button"
                              onClick={() => setActivePhoto(hero)}
                              className="group relative block w-full overflow-hidden bg-slate-900 cursor-pointer"
                            >
                              <img
                                src={hero.url}
                                alt={`Foto bukti ${hero.label}`}
                                className="aspect-[4/3] w-full object-cover group-hover:scale-[1.03] transition-transform"
                              />
                              {/* Top-left Verification Watermark */}
                              <div className="pointer-events-none absolute top-2.5 left-2.5 inline-flex items-center gap-1 rounded-md bg-slate-950/70 backdrop-blur-xs px-2 py-0.5 text-[9.5px] font-extrabold tracking-wider text-sky-200 border border-white/15">
                                <FiShield className="h-3 w-3 text-emerald-400" />
                                <span>LACAKIN VERIFIED</span>
                              </div>
                              <div className="pointer-events-none absolute top-2.5 right-2.5 inline-flex items-center gap-1 rounded-md bg-slate-950/70 backdrop-blur-xs px-2 py-0.5 text-[10px] font-bold text-white border border-white/15">
                                <FiMaximize className="h-3 w-3 text-sky-300" />
                                <span>Perbesar</span>
                              </div>
                              {/* Bottom Watermark Details */}
                              <div className="pointer-events-none absolute inset-x-0 bottom-0 bg-gradient-to-t from-slate-950/95 via-slate-950/75 to-transparent px-3 pt-7 pb-2.5 text-left text-white space-y-0.5">
                                <div className="flex items-center justify-between gap-2 text-[10.5px] font-extrabold">
                                  <span className="text-sky-300 truncate">{hero.label}</span>
                                  <span className="font-mono text-[10px] text-white/90 shrink-0">
                                    {hero.timestamp ? `${formatDateTime(hero.timestamp)} WIB` : "-"}
                                  </span>
                                </div>
                                <div className="text-[10px] text-white/90 truncate">
                                  Lokasi: {hero.location}
                                </div>
                                <div className="flex items-center justify-between gap-2 text-[9.5px] text-white/75 font-mono">
                                  <span className="truncate">Petugas: {hero.courier}</span>
                                  <span className="shrink-0">{hero.resi}</span>
                                </div>
                              </div>
                            </button>

                            <div className="p-3 space-y-1 text-xs">
                              <div className="flex items-center justify-between gap-2">
                                <span className="inline-flex items-center gap-1 rounded-full bg-blue-50 border border-blue-200 px-2 py-0.5 text-[10.5px] font-extrabold text-blue-700">
                                  {hero.label}
                                </span>
                                <span className="text-[10.5px] font-semibold text-emerald-700">
                                  Terverifikasi
                                </span>
                              </div>
                              <div className="font-bold text-slate-800 text-[11.5px] pt-0.5">
                                Lokasi: {hero.location}
                              </div>
                              {hero.notes && (
                                <p className="text-[11px] text-slate-600 leading-relaxed">
                                  {hero.notes}
                                </p>
                              )}
                            </div>
                          </div>

                          {others.length > 0 && (
                            <div className="space-y-2.5">
                              <div className="text-[11px] font-extrabold text-slate-500 uppercase tracking-wide">
                                Dokumentasi Tahapan Lainnya ({others.length})
                              </div>
                              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-1 gap-2.5">
                                {others.map((p) => (
                                  <button
                                    key={p.id}
                                    type="button"
                                    onClick={() => setActivePhoto(p)}
                                    className="group relative overflow-hidden rounded-xl border border-slate-200 bg-slate-900 text-left hover:border-blue-400 transition-all cursor-pointer"
                                  >
                                    <img
                                      src={p.url}
                                      alt={`Foto bukti ${p.label}`}
                                      className="aspect-[16/10] w-full object-cover group-hover:scale-[1.03] transition-transform"
                                    />
                                    <div className="pointer-events-none absolute top-2 left-2 inline-flex items-center gap-1 rounded-md bg-slate-950/65 px-1.5 py-0.5 text-[9px] font-extrabold text-sky-200 border border-white/10">
                                      <FiShield className="h-2.5 w-2.5 text-emerald-400" />
                                      <span>VERIFIED</span>
                                    </div>
                                    <div className="pointer-events-none absolute inset-x-0 bottom-0 bg-gradient-to-t from-slate-950/95 via-slate-950/70 to-transparent px-3 pt-6 pb-2 text-white space-y-0.5">
                                      <div className="flex items-center justify-between gap-2 text-[10.5px] font-extrabold leading-tight">
                                        <span className="truncate text-sky-200">{p.label}</span>
                                        <span className="text-[9.5px] text-white/85 font-mono shrink-0">
                                          {p.timestamp ? formatDateTime(p.timestamp) : "-"}
                                        </span>
                                      </div>
                                      <div className="text-[9.5px] text-white/80 truncate">
                                        {p.location}
                                      </div>
                                    </div>
                                  </button>
                                ))}
                              </div>
                            </div>
                          )}
                        </>
                      );
                    })()}
                  </div>
                ) : (
                  <div className="rounded-xl border border-dashed border-slate-200 bg-slate-50/70 px-3.5 py-4 text-center text-[11.5px] text-slate-500 leading-relaxed">
                    Belum ada foto bukti checkpoint untuk paket ini. Foto akan tampil otomatis setelah kurir atau petugas loket mengunggah bukti.
                  </div>
                )}
              </div>
            </div>

            {/* RIGHT 9 COLS (3+9=12): Status Box + Large Route Map + Timeline + Milestones */}
            <div className="lg:col-span-9 space-y-5">
              <div className="rounded-2xl border border-slate-200/80 bg-slate-50/60 p-4 sm:p-5 space-y-3">
                <div className="flex flex-col sm:flex-row sm:items-start justify-between gap-3">
                  <div className="flex items-center gap-3">
                    <div
                      className={`grid h-11 w-11 shrink-0 place-items-center rounded-xl ${
                        result.shipment.current_status === "BATAL"
                          ? "bg-rose-100 text-rose-600"
                          : result.shipment.current_status === "BOOKED"
                            ? "bg-amber-100 text-amber-700"
                            : "bg-emerald-100 text-emerald-700"
                      }`}
                    >
                      <FiTruck className="h-5 w-5" />
                    </div>
                    <div>
                      <div className="text-[11px] font-bold uppercase tracking-wide text-slate-400">
                        Status Pengiriman
                      </div>
                      <div
                        className={`text-lg font-extrabold leading-snug ${
                          result.shipment.current_status === "BATAL" ? "text-rose-700" : "text-blue-700"
                        }`}
                      >
                        {STATUS_LABEL[result.shipment.current_status] || result.shipment.current_status}
                      </div>
                    </div>
                  </div>
                  <div className="rounded-xl border border-slate-200 bg-white px-3.5 py-2 shrink-0 self-start">
                    <div className="flex items-center gap-1.5 text-[11px] font-semibold text-slate-400">
                      <FiCalendar className="h-3.5 w-3.5 text-blue-600" /> Pembaruan Terakhir
                    </div>
                    <div className="text-xs font-extrabold text-slate-800 mt-0.5">
                      {formatDateTime(result.shipment.updated_at)}
                    </div>
                  </div>
                </div>

                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                  <div
                    className={`rounded-xl border px-3.5 py-2.5 space-y-0.5 ${
                      result.shipment.current_status === "BOOKED"
                        ? "bg-amber-50/90 border-amber-200 text-amber-900"
                        : result.shipment.current_status === "DIPICKUP"
                          ? "bg-sky-50/90 border-sky-200 text-sky-900"
                          : result.shipment.current_status === "BATAL" || result.shipment.current_status === "GAGAL_KIRIM"
                            ? "bg-rose-50/90 border-rose-200 text-rose-900"
                            : "bg-emerald-50/90 border-emerald-200 text-emerald-900"
                    }`}
                  >
                    <div className="text-[10px] font-bold uppercase tracking-wider opacity-70">
                      Tahapan Saat Ini
                    </div>
                    <div className="text-xs font-extrabold leading-snug">
                      {result.shipment.current_status === "BOOKED" && result.shipment.payment_status === "UNPAID"
                        ? "Tahap 1 · Menunggu Pembayaran Online"
                        : result.shipment.current_status === "BOOKED"
                          ? "Tahap 1 · Menunggu Penjemputan Kurir"
                          : result.shipment.current_status === "DIPICKUP"
                            ? "Tahap 2 · Sudah Dijemput Kurir"
                            : result.shipment.current_status === "DITERIMA"
                              ? "Tahap 3 · Telah Diterima di Gerai Asal"
                              : result.shipment.current_status === "DISIMPAN"
                                ? "Tahap 4 · Sortir di Gudang Hub"
                                : result.shipment.current_status === "DALAM_PERJALANAN"
                                  ? "Tahap 4 · Dalam Perjalanan Lintas Hub"
                                  : result.shipment.current_status === "DIKIRIM"
                                    ? "Tahap 5 · Sedang Diantar Kurir"
                                    : result.shipment.current_status === "SELESAI"
                                      ? "Tahap 6 · Paket Telah Diterima Penerima"
                                      : result.shipment.current_status === "GAGAL_KIRIM"
                                        ? "Pengantaran Gagal (Dijadwalkan Ulang)"
                                        : result.shipment.current_status === "RETUR"
                                          ? "Paket Dikembalikan ke Pengirim"
                                          : "Pesanan Dibatalkan (Tidak Dipickup)"}
                    </div>
                  </div>
                  <div
                    className={`rounded-xl border px-3.5 py-2.5 space-y-0.5 ${
                      result.shipment.current_status === "BATAL"
                        ? "bg-rose-50/90 border-rose-200 text-rose-900"
                        : result.shipment.payment_status === "PAID"
                          ? "bg-emerald-50/90 border-emerald-200 text-emerald-900"
                          : result.shipment.payment_status === "COD"
                            ? "bg-blue-50/90 border-blue-200 text-blue-900"
                            : "bg-amber-50/90 border-amber-200 text-amber-900"
                    }`}
                  >
                    <div className="text-[10px] font-bold uppercase tracking-wider opacity-70">
                      Status Pembayaran
                    </div>
                    <div className="text-xs font-extrabold leading-snug">
                      {result.shipment.current_status === "BATAL"
                        ? result.shipment.payment_status === "PAID"
                          ? "Lunas (Perlu Refund)"
                          : result.shipment.channel === "ONLINE"
                            ? "Kedaluwarsa 15 Menit"
                            : "Dibatalkan"
                        : result.shipment.payment_status === "PAID"
                          ? "Lunas Terverifikasi"
                          : result.shipment.payment_status === "COD"
                            ? "COD (Bayar Tunai oleh Penerima)"
                            : result.shipment.channel === "ONLINE"
                              ? "Menunggu Pembayaran Online"
                              : "Belum Lunas di Loket"}
                    </div>
                  </div>
                </div>
                {isTrackedUnpaid && (
                  <div className="flex flex-wrap items-center gap-2">
                    <span className="inline-flex items-center gap-1 rounded-lg bg-amber-600 px-2.5 py-1 text-[11px] font-extrabold text-white">
                      <FiClock className="h-3 w-3" />
                      Sisa Waktu Bayar: <span className="mono">{trackedCountdownMmss}</span>
                    </span>
                    <button
                      type="button"
                      onClick={() => {
                        setPayTab("qris");
                        setPayModalOpen(true);
                      }}
                      className="inline-flex items-center gap-1 rounded-lg bg-blue-600 px-2.5 py-1 text-[11px] font-bold text-white hover:bg-blue-700 cursor-pointer"
                    >
                      <FiCreditCard className="h-3 w-3" />
                      Bayar via QRIS
                    </button>
                    <button
                      type="button"
                      onClick={() => {
                        setPayTab("va");
                        setPayModalOpen(true);
                      }}
                      className="inline-flex items-center gap-1 rounded-lg border border-blue-300 bg-white px-2.5 py-1 text-[11px] font-bold text-blue-700 hover:bg-blue-50 cursor-pointer"
                    >
                      <FiCreditCard className="h-3 w-3" />
                      Bayar via Virtual Account
                    </button>
                  </div>
                )}

                <div className="text-xs text-slate-500">
                  {result.shipment.current_status === "BATAL"
                    ? `${result.shipment.current_location}.`
                    : `Posisi terkini di ${result.shipment.current_location}.`}
                </div>
              </div>

              {/* LARGE ROUTE MAP CARD */}
              <div className="rounded-2xl border border-slate-200/80 bg-white p-4 sm:p-5 space-y-3.5">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <div className="flex items-center gap-2 text-sm font-extrabold text-slate-900">
                    <FiMapPin className="h-4 w-4 text-blue-600" />
                    Peta Rute dan Posisi Pengiriman Jawa Timur
                  </div>
                  <div className="flex items-center gap-2 text-xs font-bold text-slate-700">
                    <span className="rounded-lg bg-slate-100 px-2.5 py-1">
                      Asal: {result.shipment.origin_city || "-"}
                    </span>
                    <FiArrowRight className="h-3.5 w-3.5 text-blue-600" />
                    <span className="rounded-lg bg-blue-50 text-blue-700 px-2.5 py-1">
                      Tujuan: {result.shipment.dest_city || "-"}
                    </span>
                  </div>
                </div>
                <EastJavaMap
                  mode="route"
                  originCity={result.shipment.origin_city}
                  destCity={result.shipment.dest_city}
                  currentLocation={result.shipment.current_location}
                  heightClass="h-[300px] sm:h-[340px]"
                />
              </div>

              {/* TIMELINE + MILESTONES FULL WIDTH ON RIGHT 8 COLS */}
              <div className="space-y-5">

              <div>
                <div className="flex items-center gap-2 text-sm font-extrabold text-slate-900 mb-3">
                  <FiLayers className="h-4 w-4 text-blue-600" />
                  Riwayat Pengiriman
                </div>
                <div className="space-y-2">
                  {(result.events || []).map((ev, idx) => {
                    const isLatest = idx === 0;
                    const evProof = (result.proofs || []).find((p) => Number(p.event_id) === Number(ev.id));
                    return (
                      <div
                        key={ev.id}
                        className={`flex items-start justify-between gap-3 rounded-xl p-3 border ${isLatest
                          ? "border-blue-200 bg-blue-50/80"
                          : "border-slate-100 bg-white"
                          }`}
                      >
                        <div className="flex items-start gap-3 min-w-0">
                          <div
                            className={`mt-0.5 grid h-6 w-6 shrink-0 place-items-center rounded-full text-white ${isLatest ? "bg-blue-600" : "bg-emerald-500"
                              }`}
                          >
                            <FiCheck className="h-3.5 w-3.5" />
                          </div>
                          <div className="min-w-0">
                            <div className={`text-xs font-extrabold ${isLatest ? "text-blue-800" : "text-slate-900"}`}>
                              {STATUS_LABEL[ev.status] || ev.status}
                            </div>
                            <div className="text-xs text-slate-600 mt-0.5">{ev.location}</div>
                            {ev.notes && <div className="text-[11px] text-slate-400 mt-0.5">{ev.notes}</div>}
                            {evProof && (
                              <button
                                type="button"
                                onClick={() =>
                                  setActivePhoto({
                                    ...evProof,
                                    status: ev.status,
                                    label: STATUS_LABEL[ev.status] || ev.status,
                                    location: ev.location,
                                    notes: ev.notes || "",
                                    timestamp: ev.recorded_at || evProof.taken_at,
                                    courier:
                                      ev.actor_name ||
                                      result.assigned_courier?.full_name ||
                                      "Petugas LacakIn",
                                    resi: result.shipment.code,
                                  })
                                }
                                className="mt-1.5 inline-flex items-center gap-1 rounded-lg bg-white border border-blue-200 px-2.5 py-1 text-[11px] font-bold text-blue-700 hover:bg-blue-50 cursor-pointer"
                              >
                                <FiCamera className="h-3 w-3" />
                                Lihat Foto Bukti
                              </button>
                            )}
                          </div>
                        </div>
                        <span className="text-[11px] font-semibold text-slate-400 whitespace-nowrap shrink-0">
                          {formatDateTime(ev.recorded_at)}
                        </span>
                      </div>
                    );
                  })}
                </div>
              </div>

              {/* Alur Tahapan End-to-End 3 kolom di bawah Riwayat Pengiriman agar seimbang dan tanpa ruang kosong */}
              <div className="rounded-2xl border border-slate-200/80 bg-slate-50/50 p-4 space-y-3">
                <div className="flex items-center justify-between gap-2">
                  <div className="flex items-center gap-2 text-xs font-extrabold text-slate-900">
                    <FiTruck className="h-4 w-4 text-blue-600" />
                    Tahapan Perjalanan Paket
                  </div>
                  <span className="rounded-full bg-blue-50 px-2.5 py-0.5 text-[10px] font-extrabold text-blue-700">
                    Alur Standar
                  </span>
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-3 gap-2.5 text-xs">
                  {[
                    {
                      step: "1. Pemesanan dan Penugasan",
                      desc:
                        result.shipment.current_status === "BATAL"
                          ? "Pesanan dibatalkan sehingga tidak dijadwalkan ke kurir."
                          : result.shipment.payment_status === "UNPAID"
                            ? "Menunggu pembayaran online sebelum kurir ditugaskan."
                            : `Order tercatat, kurir wilayah ${result.shipment.origin_city || "asal"} ditugaskan.`,
                      done: result.shipment.current_status !== "BATAL" && result.shipment.payment_status !== "UNPAID",
                    },
                    {
                      step: "2. Sudah Dipickup Kurir",
                      desc: "Kurir menjemput paket dari pengirim menuju gerai asal.",
                      done: result.shipment.current_status !== "BOOKED" && result.shipment.current_status !== "BATAL",
                    },
                    {
                      step: "3. Diterima di Gerai Asal",
                      desc: "Paket tiba di gerai asal dan diverifikasi berat serta jenisnya.",
                      done: !["BOOKED", "DIPICKUP", "BATAL"].includes(result.shipment.current_status),
                    },
                    {
                      step: "4. Sortir Gudang dan Transit",
                      desc: `Pengiriman lintas hub menuju wilayah ${result.shipment.dest_city || "tujuan"}.`,
                      done: ["DISIMPAN", "DALAM_PERJALANAN", "DIKIRIM", "SELESAI"].includes(
                        result.shipment.current_status
                      ),
                    },
                    {
                      step: "5. Pengantaran Kurir Tujuan",
                      desc: `Kurir area ${result.shipment.dest_city || "tujuan"} mengantar paket ke alamat penerima.`,
                      done: ["DIKIRIM", "SELESAI"].includes(result.shipment.current_status),
                    },
                    {
                      step: "6. Selesai dan Bukti Foto",
                      desc: "Serah terima paket ke penerima wajib disertai foto bukti.",
                      done: result.shipment.current_status === "SELESAI",
                    },
                  ].map((m) => (
                    <div
                      key={m.step}
                      className={`rounded-xl border p-2.5 flex items-start gap-2.5 ${
                        m.done ? "border-emerald-200/80 bg-emerald-50/50" : "border-slate-200/80 bg-white"
                      }`}
                    >
                      <span
                        className={`mt-0.5 grid h-5 w-5 shrink-0 place-items-center rounded-full text-[10px] font-extrabold ${
                          m.done ? "bg-emerald-500 text-white" : "bg-slate-200 text-slate-600"
                        }`}
                      >
                        {m.done ? "✓" : "•"}
                      </span>
                      <div className="min-w-0">
                        <div className="font-extrabold text-slate-900 text-[11.5px] leading-snug">{m.step}</div>
                        <div className="text-[11px] text-slate-500 leading-relaxed mt-0.5">{m.desc}</div>
                      </div>
                    </div>
                  ))}
                </div>
              </div>

              {activePhoto && (
                <div
                  className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/80 p-4 backdrop-blur-xs"
                  onClick={() => setActivePhoto(null)}
                >
                  <div
                    className="w-full max-w-2xl overflow-hidden rounded-2xl bg-white shadow-2xl border border-slate-200"
                    onClick={(e) => e.stopPropagation()}
                  >
                    <div className="flex items-center justify-between px-4 py-3 border-b border-slate-100">
                      <div className="min-w-0">
                        <div className="flex items-center gap-2">
                          <span className="text-sm font-extrabold text-slate-900 truncate">
                            {activePhoto.label || "Foto Bukti Pengiriman"}
                          </span>
                          <span className="rounded-full bg-emerald-50 border border-emerald-200 px-2 py-0.5 text-[10px] font-extrabold text-emerald-700 shrink-0">
                            Terverifikasi
                          </span>
                        </div>
                        <div className="text-[11px] text-slate-500 truncate mt-0.5">
                          {activePhoto.location || "-"} · {activePhoto.timestamp ? `${formatDateTime(activePhoto.timestamp)} WIB` : result.shipment.code}
                        </div>
                      </div>
                      <button
                        type="button"
                        onClick={() => setActivePhoto(null)}
                        className="inline-flex h-8 w-8 shrink-0 items-center justify-center rounded-lg text-slate-400 hover:bg-slate-100 hover:text-slate-700 cursor-pointer"
                      >
                        <FiX className="h-4 w-4" />
                      </button>
                    </div>
                    <div className="relative bg-slate-950 flex items-center justify-center max-h-[75vh] overflow-hidden">
                      <img
                        src={activePhoto.url}
                        alt={`Pratinjau ${activePhoto.label || "foto bukti"}`}
                        className="max-h-[75vh] w-full object-contain"
                      />
                      {/* Top-left Official Watermark Stamp */}
                      <div className="pointer-events-none absolute top-3 left-3 inline-flex items-center gap-1.5 rounded-lg bg-slate-950/75 backdrop-blur-xs px-2.5 py-1 text-[10.5px] font-extrabold tracking-wider text-sky-200 border border-white/15 shadow-sm">
                        <FiShield className="h-3.5 w-3.5 text-emerald-400" />
                        <span>LACAKIN VERIFIED · {activePhoto.resi || result.shipment.code}</span>
                      </div>
                      {/* Bottom Full-Detail Watermark Bar */}
                      <div className="pointer-events-none absolute inset-x-0 bottom-0 bg-gradient-to-t from-slate-950/95 via-slate-950/80 to-transparent px-4 pt-10 pb-3.5 text-white space-y-1">
                        <div className="flex flex-wrap items-center justify-between gap-2">
                          <span className="inline-flex items-center gap-1 rounded-md bg-blue-600/90 px-2 py-0.5 text-[11px] font-extrabold text-white">
                            {activePhoto.label || "Bukti Checkpoint"}
                          </span>
                          <span className="font-mono text-xs font-bold text-sky-200">
                            {activePhoto.timestamp
                              ? `${formatDateTime(activePhoto.timestamp)} WIB`
                              : "-"}
                          </span>
                        </div>
                        <div className="text-xs font-bold text-white/95">
                          Lokasi: {activePhoto.location || "-"}
                        </div>
                        <div className="flex flex-wrap items-center justify-between gap-2 text-[11px] text-white/80">
                          <span>Petugas atau Kurir: <strong className="text-white">{activePhoto.courier || "Petugas LacakIn"}</strong></span>
                          <span className="font-mono text-white/75">{activePhoto.resi || result.shipment.code}</span>
                        </div>
                        {activePhoto.notes && (
                          <div className="text-[11px] text-slate-300 italic pt-0.5">
                            Catatan: {activePhoto.notes}
                          </div>
                        )}
                      </div>
                    </div>
                  </div>
                </div>
              )}
              </div>
            </div>
          </div>
        </section>
      ) : pendingVerify ? null : (
        <ResponsiveSlider />
      )}

      {/* BOTTOM PROMO & FEATURES STRIP */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-5">
        <div className="lg:col-span-8 rounded-2xl border border-slate-200/80 bg-white p-5 sm:p-6 shadow-xs flex flex-col sm:flex-row sm:items-center justify-between gap-5">
          <div className="max-w-xs">
            <h3 className="text-base sm:text-lg font-extrabold text-slate-900 leading-snug">
              Kirim Paket Lebih Aman, Cepat, dan Mudah Bersama LacakIn
            </h3>
          </div>
          <div className="grid grid-cols-2 sm:grid-cols-4 gap-4 flex-1">
            {[
              { icon: FiTruck, label: "Pengiriman Cepat" },
              { icon: FiShield, label: "Jaminan Keamanan" },
              { icon: FiMapPin, label: "Pelacakan Langsung" },
              { icon: FiLayers, label: "Berbagai Layanan" },
            ].map((f) => {
              const FIcon = f.icon;
              return (
                <div key={f.label} className="flex flex-col items-center text-center gap-1.5">
                  <div className="grid h-10 w-10 place-items-center rounded-xl bg-blue-50 text-blue-600">
                    <FIcon className="h-5 w-5" />
                  </div>
                  <span className="text-xs font-bold text-slate-700 leading-tight">{f.label}</span>
                </div>
              );
            })}
          </div>
        </div>

        <div className="lg:col-span-4 rounded-2xl bg-gradient-to-br from-[#eef5ff] to-[#dbeafe] border border-blue-200/70 p-5 sm:p-6 flex flex-col items-center justify-center text-center">
          <h3 className="text-base font-extrabold text-slate-900">Hitung Ongkir Jawa Timur</h3>
          <p className="text-xs text-slate-600 mt-1 max-w-xs leading-relaxed">
            Bandingkan estimasi tarif Reguler, Ekspres, dan Sameday untuk 38 kabupaten dan kota.
          </p>
          <Link
            to="/tarif"
            className="mt-3.5 inline-flex min-h-[38px] items-center justify-center gap-1.5 rounded-xl bg-blue-600 px-5 text-xs font-bold text-white hover:bg-blue-700 no-underline"
          >
            Cek Tarif Sekarang
          </Link>
        </div>
      </div>

      {scannerOpen && (
        <BarcodeScanner onDetected={handleDetected} onClose={() => setScannerOpen(false)} />
      )}
      {result?.shipment && (
        <DummyPaymentModal
          open={payModalOpen}
          onClose={() => setPayModalOpen(false)}
          code={result.shipment.code}
          totalCost={result.shipment.total_cost}
          serviceName={result.shipment.service_name || result.shipment.service_code}
          originCity={result.shipment.origin_city}
          destCity={result.shipment.dest_city}
          initialTab={payTab}
          createdAt={result.shipment.updated_at}
          onSuccess={(res) => {
            showToast(
              `Pembayaran Lunas via ${res?.payment_method || "Gateway"}. Kurir penjemputan telah ditugaskan!`,
              "success"
            );
            performTrack(result.shipment.code);
          }}
        />
      )}
    </motion.div>
  );
}
