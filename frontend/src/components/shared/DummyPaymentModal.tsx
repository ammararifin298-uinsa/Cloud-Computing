import React, { useEffect, useMemo, useState } from "react";
import {
  FiCheck,
  FiCheckCircle,
  FiClock,
  FiCopy,
  FiCreditCard,
  FiLock,
  FiRefreshCw,
  FiShield,
  FiSmartphone,
  FiTruck,
  FiX,
} from "react-icons/fi";
import { apiFetch, formatRupiah } from "@/lib/api.js";

const BANKS = [
  { id: "BCA", name: "BCA Virtual Account", prefix: "88010", color: "bg-blue-700 text-white" },
  { id: "MANDIRI", name: "Mandiri Virtual Account", prefix: "89020", color: "bg-amber-600 text-white" },
  { id: "BRI", name: "BRI Virtual Account", prefix: "88810", color: "bg-sky-700 text-white" },
  { id: "BNI", name: "BNI Virtual Account", prefix: "88080", color: "bg-orange-600 text-white" },
];

const FIFTEEN_MIN_MS = 15 * 60 * 1000;

export function getOrCreatePaymentDeadline(code: string, createdAt?: string): number {
  if (!code || typeof window === "undefined") return Date.now() + FIFTEEN_MIN_MS;
  const key = `lacakin_pay_deadline_${code}`;
  const stored = Number(localStorage.getItem(key) || "0");
  if (stored > Date.now()) {
    return stored;
  }
  const baseTime = createdAt ? new Date(createdAt).getTime() : Date.now();
  const candidate = Number.isFinite(baseTime) && baseTime + FIFTEEN_MIN_MS > Date.now()
    ? baseTime + FIFTEEN_MIN_MS
    : Date.now() + FIFTEEN_MIN_MS;
  localStorage.setItem(key, String(candidate));
  return candidate;
}

export function usePaymentCountdown(code?: string, createdAt?: string, active = true) {
  const [secondsLeft, setSecondsLeft] = useState<number>(() => {
    if (!code || !active) return 900;
    const deadline = getOrCreatePaymentDeadline(code, createdAt);
    return Math.max(0, Math.floor((deadline - Date.now()) / 1000));
  });

  useEffect(() => {
    if (!code || !active) return;
    const deadline = getOrCreatePaymentDeadline(code, createdAt);
    const update = () => {
      setSecondsLeft(Math.max(0, Math.floor((deadline - Date.now()) / 1000)));
    };
    update();
    const timer = setInterval(update, 1000);
    return () => clearInterval(timer);
  }, [code, createdAt, active]);

  const mins = String(Math.floor(secondsLeft / 60)).padStart(2, "0");
  const secs = String(secondsLeft % 60).padStart(2, "0");
  return { secondsLeft, formatted: `${mins}:${secs}`, expired: secondsLeft <= 0 };
}

/**
 * Generates a deterministic 25x25 QR-like SVG matrix with valid finder patterns,
 * timing patterns, and data modules hashed from the QRIS payload string.
 */
function buildQrMatrix(payload: string): boolean[][] {
  const size = 25;
  const grid: boolean[][] = Array.from({ length: size }, () => Array(size).fill(false));
  const reserved: boolean[][] = Array.from({ length: size }, () => Array(size).fill(false));

  const placeFinder = (r0: number, c0: number) => {
    for (let r = -1; r <= 7; r++) {
      for (let c = -1; c <= 7; c++) {
        const rr = r0 + r;
        const cc = c0 + c;
        if (rr < 0 || rr >= size || cc < 0 || cc >= size) continue;
        reserved[rr][cc] = true;
        const inOuter = r >= 0 && r <= 6 && c >= 0 && c <= 6;
        const onBorder = r === 0 || r === 6 || c === 0 || c === 6;
        const inCore = r >= 2 && r <= 4 && c >= 2 && c <= 4;
        grid[rr][cc] = inOuter && (onBorder || inCore);
      }
    }
  };

  placeFinder(0, 0);
  placeFinder(0, size - 7);
  placeFinder(size - 7, 0);

  for (let r = -2; r <= 2; r++) {
    for (let c = -2; c <= 2; c++) {
      const rr = 18 + r;
      const cc = 18 + c;
      reserved[rr][cc] = true;
      grid[rr][cc] = Math.abs(r) === 2 || Math.abs(c) === 2 || (r === 0 && c === 0);
    }
  }

  for (let i = 8; i < size - 8; i++) {
    reserved[6][i] = true;
    reserved[i][6] = true;
    grid[6][i] = i % 2 === 0;
    grid[i][6] = i % 2 === 0;
  }

  let hash = 2166136261;
  for (let i = 0; i < payload.length; i++) {
    hash ^= payload.charCodeAt(i);
    hash = Math.imul(hash, 16777619);
  }

  for (let r = 0; r < size; r++) {
    for (let c = 0; c < size; c++) {
      if (reserved[r][c]) continue;
      hash ^= (r * 31 + c * 17 + payload.charCodeAt((r * size + c) % payload.length)) & 0xff;
      hash = Math.imul(hash, 16777619);
      grid[r][c] = (Math.abs(hash) & 3) !== 0;
    }
  }

  return grid;
}

interface DummyPaymentModalProps {
  open: boolean;
  onClose: () => void;
  code: string;
  totalCost: number;
  serviceName?: string;
  originCity?: string;
  destCity?: string;
  createdAt?: string;
  initialTab?: "qris" | "va";
  onSuccess?: (result: {
    payment_ref: string;
    payment_method: string;
    shipment?: Record<string, unknown>;
    assigned_courier?: {
      full_name?: string;
      employee_code?: string;
      vehicle_type?: string;
      phone?: string;
    } | null;
  }) => void;
}

export function DummyPaymentModal({
  open,
  onClose,
  code,
  totalCost,
  serviceName = "Reguler",
  originCity = "Jawa Timur",
  destCity = "Jawa Timur",
  createdAt,
  initialTab = "qris",
  onSuccess,
}: DummyPaymentModalProps) {
  const [tab, setTab] = useState<"qris" | "va">(initialTab);
  const [bank, setBank] = useState("BCA");
  const [copiedVa, setCopiedVa] = useState(false);
  const [paying, setPaying] = useState(false);
  const [error, setError] = useState("");
  const [paidInfo, setPaidInfo] = useState<{
    payment_ref: string;
    payment_method: string;
    assigned_courier?: {
      full_name?: string;
      employee_code?: string;
      vehicle_type?: string;
      phone?: string;
    } | null;
  } | null>(null);

  const { formatted: countdownText } = usePaymentCountdown(code, createdAt, !paidInfo);

  useEffect(() => {
    if (!open) return;
    setTab(initialTab);
    setError("");
  }, [open, initialTab]);

  useEffect(() => {
    setPaidInfo(null);
  }, [code]);

  const selectedBank = BANKS.find((b) => b.id === bank) || BANKS[0];

  const vaNumber = useMemo(() => {
    const digits = (code || "").replace(/\D/g, "").padEnd(11, "8").slice(0, 11);
    const raw = `${selectedBank.prefix}${digits}`;
    return raw.replace(/(.{4})/g, "$1 ").trim();
  }, [code, selectedBank.prefix]);

  const qrisPayload = useMemo(
    () =>
      `00020101021226580016ID.CO.LACAKIN.WWW0118936009180000012345520453995303360540${String(
        totalCost || 0
      ).length}${totalCost || 0}5802ID5916LACAKIN LOGISTIK6008SURABAYA62190515${code}6304A9C1`,
    [code, totalCost]
  );

  const qrMatrix = useMemo(() => buildQrMatrix(qrisPayload), [qrisPayload]);

  if (!open) return null;

  const copyVa = async () => {
    const clean = vaNumber.replace(/\s+/g, "");
    try {
      await navigator.clipboard.writeText(clean);
    } catch {
      // ignore
    }
    setCopiedVa(true);
    setTimeout(() => setCopiedVa(false), 2000);
  };

  const simulatePay = async () => {
    setPaying(true);
    setError("");
    try {
      const res = await apiFetch(`/api/orders/${encodeURIComponent(code)}/pay-simulate`, {
        method: "POST",
        body: {
          method: tab === "qris" ? "QRIS" : "VA",
          bank: tab === "va" ? selectedBank.id : "QRIS",
        },
      });
      if (typeof window !== "undefined") {
        localStorage.removeItem(`lacakin_pay_deadline_${code}`);
      }
      setPaidInfo({
        payment_ref: res.payment_ref,
        payment_method: res.payment_method,
        assigned_courier: res.assigned_courier || null,
      });
      if (onSuccess) onSuccess(res);
    } catch (err: unknown) {
      setError(err instanceof Error ? err.message : "Gagal memproses simulasi pembayaran.");
    } finally {
      setPaying(false);
    }
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/65 p-4 backdrop-blur-xs"
      role="dialog"
      aria-modal="true"
      aria-label="Simulasi Payment Gateway LacakIn"
    >
      <div className="w-full max-w-[460px] overflow-hidden rounded-3xl border border-slate-200 bg-white shadow-2xl">
        {/* Top Gateway Header */}
        <div className="bg-gradient-to-r from-[#0a1d4e] via-[#0f2b6d] to-[#1d4ed8] px-5 py-4 text-white flex items-center justify-between">
          <div className="flex items-center gap-2.5">
            <div className="grid h-9 w-9 place-items-center rounded-xl bg-white/15 border border-white/20">
              <FiShield className="h-5 w-5 text-sky-300" />
            </div>
            <div>
              <div className="flex items-center gap-1.5 text-sm font-extrabold tracking-tight">
                <span>LacakIn Pay</span>
                <span className="rounded-full bg-amber-400/20 border border-amber-300/40 px-2 py-0.5 text-[10px] font-bold text-amber-200">
                  SANDBOX
                </span>
              </div>
              <div className="text-[11px] text-blue-100/85">
                Payment Gateway Simulasi · Resi {code}
              </div>
            </div>
          </div>
          <button
            type="button"
            onClick={onClose}
            aria-label="Tutup"
            className="inline-flex h-8 w-8 items-center justify-center rounded-xl bg-white/10 text-white hover:bg-white/20 cursor-pointer"
          >
            <FiX className="h-4 w-4" />
          </button>
        </div>

        {/* Summary Bar */}
        <div className="flex items-center justify-between border-b border-slate-200 bg-slate-50/80 px-5 py-3">
          <div>
            <div className="text-[11px] font-bold uppercase tracking-wider text-slate-400">
              Total Tagihan
            </div>
            <div className="text-lg font-extrabold text-slate-900">
              {formatRupiah(totalCost)}
            </div>
            <div className="text-[11px] text-slate-500">
              {originCity} → {destCity} · {serviceName}
            </div>
          </div>
          {!paidInfo && (
            <div className="text-right">
              <div className="text-[10px] font-bold uppercase text-slate-400">Sisa Waktu</div>
              <div className="mt-0.5 inline-flex items-center gap-1.5 rounded-xl border border-amber-200 bg-amber-50 px-2.5 py-1 text-xs font-extrabold text-amber-800">
                <FiClock className="h-3.5 w-3.5 text-amber-600" />
                {countdownText}
              </div>
            </div>
          )}
        </div>

        {paidInfo ? (
          <div className="p-6 text-center space-y-4">
            <div className="mx-auto grid h-14 w-14 place-items-center rounded-full bg-emerald-100 text-emerald-600">
              <FiCheckCircle className="h-8 w-8" />
            </div>
            <div>
              <h3 className="text-lg font-extrabold text-slate-900">
                Pembayaran Lunas dan Kurir Ditugaskan!
              </h3>
              <p className="text-xs text-slate-500 mt-1">
                Pembayaran resi <strong className="mono text-slate-800">{code}</strong> telah diverifikasi. Kurir wilayah <strong>{originCity}</strong> kini ditugaskan menjemput paket menuju gerai asal.
              </p>
            </div>
            <div className="rounded-2xl border border-slate-200 bg-slate-50/80 p-3.5 text-xs space-y-1.5 text-left">
              <div className="flex justify-between">
                <span className="text-slate-500">Metode Pembayaran</span>
                <span className="font-bold text-slate-900">{paidInfo.payment_method}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-slate-500">No. Referensi</span>
                <span className="mono font-bold text-blue-700">{paidInfo.payment_ref}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-slate-500">Status Pembayaran</span>
                <span className="font-extrabold text-emerald-700">Lunas ({formatRupiah(totalCost)})</span>
              </div>
              {paidInfo.assigned_courier && (
                <div className="pt-1.5 mt-1.5 border-t border-slate-200 flex items-center justify-between gap-2">
                  <span className="inline-flex items-center gap-1.5 text-slate-500">
                    <FiTruck className="h-3.5 w-3.5 text-blue-600" />
                    Kurir Penjemput ({originCity})
                  </span>
                  <span className="font-extrabold text-slate-900">
                    {paidInfo.assigned_courier.full_name} ({paidInfo.assigned_courier.employee_code})
                  </span>
                </div>
              )}
            </div>
            <button
              type="button"
              onClick={onClose}
              className="w-full h-11 rounded-xl bg-emerald-600 text-sm font-bold text-white hover:bg-emerald-700 cursor-pointer"
            >
              Selesai dan Lihat Status Penjemputan
            </button>
          </div>
        ) : (
          <div className="p-5 space-y-4">
            {/* Method Switcher */}
            <div className="grid grid-cols-2 gap-2 rounded-2xl bg-slate-100 p-1">
              <button
                type="button"
                onClick={() => setTab("qris")}
                className={`inline-flex items-center justify-center gap-2 rounded-xl py-2 text-xs font-extrabold transition-colors cursor-pointer ${
                  tab === "qris"
                    ? "bg-white text-blue-700 shadow-xs"
                    : "text-slate-600 hover:text-slate-900"
                }`}
              >
                <FiSmartphone className="h-4 w-4" />
                QRIS Instan
              </button>
              <button
                type="button"
                onClick={() => setTab("va")}
                className={`inline-flex items-center justify-center gap-2 rounded-xl py-2 text-xs font-extrabold transition-colors cursor-pointer ${
                  tab === "va"
                    ? "bg-white text-blue-700 shadow-xs"
                    : "text-slate-600 hover:text-slate-900"
                }`}
              >
                <FiCreditCard className="h-4 w-4" />
                Virtual Account
              </button>
            </div>

            {error && (
              <div className="rounded-xl border border-rose-200 bg-rose-50 px-3.5 py-2.5 text-xs font-semibold text-rose-700">
                {error}
              </div>
            )}

            {tab === "qris" ? (
              <div className="space-y-3 text-center">
                <div className="mx-auto w-fit rounded-2xl border-2 border-slate-200 bg-white p-3.5 shadow-xs">
                  <div className="flex items-center justify-between gap-4 border-b border-slate-100 pb-2 mb-2 text-left">
                    <div>
                      <div className="text-[11px] font-extrabold text-slate-900">
                        PT LACAKIN LOGISTIK JATIM
                      </div>
                      <div className="text-[9.5px] font-semibold text-slate-400">
                        NMID: ID1026008899123 · A01
                      </div>
                    </div>
                    <span className="rounded bg-rose-600 px-1.5 py-0.5 text-[10px] font-extrabold text-white tracking-wider">
                      QRIS
                    </span>
                  </div>

                  <div className="mx-auto bg-white p-1.5 rounded-lg inline-block">
                    <svg
                      viewBox="0 0 25 25"
                      className="h-44 w-44"
                      shapeRendering="crispEdges"
                      aria-label={`QRIS ${code}`}
                    >
                      <rect width="25" height="25" fill="#ffffff" />
                      {qrMatrix.map((row, r) =>
                        row.map((cell, c) =>
                          cell ? (
                            <rect key={`${r}-${c}`} x={c} y={r} width={1} height={1} fill="#0f172a" />
                          ) : null
                        )
                      )}
                    </svg>
                  </div>

                  <div className="mt-1.5 text-[10px] font-semibold text-slate-500">
                    Menerima GoPay, OVO, DANA, ShopeePay, BCA mobile, Livin&apos; Mandiri, BRImo
                  </div>
                </div>

                <button
                  type="button"
                  onClick={simulatePay}
                  disabled={paying}
                  className="inline-flex h-11 w-full items-center justify-center gap-2 rounded-xl bg-blue-600 px-4 text-xs sm:text-sm font-extrabold text-white shadow-sm hover:bg-blue-700 cursor-pointer disabled:opacity-50"
                >
                  {paying ? (
                    <>
                      <FiRefreshCw className="h-4 w-4 animate-spin" />
                      Memverifikasi Pembayaran QRIS...
                    </>
                  ) : (
                    <>
                      <FiCheckCircle className="h-4 w-4" />
                      Simulasi Scan dan Bayar QRIS Sekarang
                    </>
                  )}
                </button>
              </div>
            ) : (
              <div className="space-y-3.5">
                <div className="grid grid-cols-4 gap-2">
                  {BANKS.map((b) => (
                    <button
                      key={b.id}
                      type="button"
                      onClick={() => setBank(b.id)}
                      className={`rounded-xl border py-2 text-xs font-extrabold transition-all cursor-pointer ${
                        bank === b.id
                          ? "border-blue-600 bg-blue-50 text-blue-700 ring-2 ring-blue-500/20"
                          : "border-slate-200 bg-white text-slate-700 hover:bg-slate-50"
                      }`}
                    >
                      {b.id}
                    </button>
                  ))}
                </div>

                <div className="rounded-2xl border border-slate-200 bg-slate-50/80 p-4 space-y-2">
                  <div className="flex items-center justify-between">
                    <span className="text-xs font-bold text-slate-500">{selectedBank.name}</span>
                    <span className={`rounded-md px-2 py-0.5 text-[10px] font-extrabold ${selectedBank.color}`}>
                      {selectedBank.id}
                    </span>
                  </div>
                  <div className="flex items-center justify-between gap-2 pt-1">
                    <div className="mono text-lg sm:text-xl font-extrabold tracking-wider text-slate-900">
                      {vaNumber}
                    </div>
                    <button
                      type="button"
                      onClick={copyVa}
                      className="inline-flex h-8 items-center gap-1.5 rounded-lg border border-slate-200 bg-white px-2.5 text-xs font-bold text-slate-700 hover:bg-slate-100 cursor-pointer"
                    >
                      {copiedVa ? <FiCheck className="h-3.5 w-3.5 text-emerald-600" /> : <FiCopy className="h-3.5 w-3.5" />}
                      {copiedVa ? "Tersalin" : "Salin VA"}
                    </button>
                  </div>
                  <div className="text-[11px] text-slate-500 pt-1">
                    Timer 15 menit tetap berjalan meskipun jendela ini ditutup. Setelah dibayar, kurir wilayah {originCity} otomatis ditugaskan.
                  </div>
                </div>

                <button
                  type="button"
                  onClick={simulatePay}
                  disabled={paying}
                  className="inline-flex h-11 w-full items-center justify-center gap-2 rounded-xl bg-blue-600 px-4 text-xs sm:text-sm font-extrabold text-white shadow-sm hover:bg-blue-700 cursor-pointer disabled:opacity-50"
                >
                  {paying ? (
                    <>
                      <FiRefreshCw className="h-4 w-4 animate-spin" />
                      Memverifikasi Transfer VA {selectedBank.id}...
                    </>
                  ) : (
                    <>
                      <FiCheckCircle className="h-4 w-4" />
                      Simulasi Transfer VA {selectedBank.id} Sekarang
                    </>
                  )}
                </button>
              </div>
            )}

            <div className="flex items-center justify-center gap-1.5 text-[11px] text-slate-400">
              <FiLock className="h-3 w-3" />
              <span>Simulasi Payment Gateway LacakIn · Timer Tersimpan Otomatis</span>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
