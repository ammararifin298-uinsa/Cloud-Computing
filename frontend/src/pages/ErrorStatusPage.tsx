import React from "react";
import { Link, useLocation, useNavigate } from "react-router-dom";
import {
  FiArrowLeft,
  FiCompass,
  FiHome,
  FiLock,
  FiLogIn,
  FiSearch,
  FiShieldOff,
} from "react-icons/fi";
import { useAuth } from "../context/AuthContext.jsx";

interface ErrorStatusPageProps {
  code?: 401 | 403 | 404;
  reason?: "unauthenticated" | "role" | "not_found";
}

export default function ErrorStatusPage({
  code = 404,
  reason = "not_found",
}: ErrorStatusPageProps) {
  const { isAuthenticated, user } = useAuth();
  const location = useLocation();
  const navigate = useNavigate();

  const isAuthNeeded = code === 401 || reason === "unauthenticated";
  const isForbidden = code === 403 && reason === "role";

  const meta = isAuthNeeded
    ? {
        codeText: "401",
        badge: "Autentikasi Diperlukan · 401",
        badgeClass: "bg-amber-50 text-amber-800 border-amber-200",
        iconWrap: "bg-amber-100 text-amber-700",
        title: "Halaman Ini Khusus Pegawai Terdaftar",
        desc: "Anda mencoba mengakses area internal LacakIn secara langsung tanpa sesi login yang aktif. Silakan masuk terlebih dahulu untuk melanjutkan.",
        Icon: FiLock,
      }
    : isForbidden
    ? {
        codeText: "403",
        badge: "Akses Ditolak · 403",
        badgeClass: "bg-rose-50 text-rose-800 border-rose-200",
        iconWrap: "bg-rose-100 text-rose-700",
        title: "Hak Akses Role Tidak Mencukupi",
        desc: `Akun Anda (${user?.full_name || "Pegawai"} · ${String(user?.role || "").toUpperCase()}) tidak memiliki izin untuk membuka halaman ini. Permintaan akses ditolak oleh kontrol RBAC LacakIn.`,
        Icon: FiShieldOff,
      }
    : {
        codeText: "404",
        badge: "Halaman Tidak Ditemukan · 404",
        badgeClass: "bg-blue-50 text-blue-800 border-blue-200",
        iconWrap: "bg-blue-100 text-blue-700",
        title: "Alamat atau Direktori Tidak Tersedia",
        desc: "Tautan yang Anda buka tidak ditemukan di sistem LacakIn. Pastikan penulisan alamat benar atau gunakan navigasi resmi di bawah ini.",
        Icon: FiCompass,
      };

  const StatusIcon = meta.Icon;

  return (
    <div className="relative min-h-[calc(100dvh-140px)] w-full overflow-hidden rounded-3xl bg-gradient-to-br from-[#1b5be0] via-[#dbeafe] to-[#0c2d7a] flex items-center justify-center p-4 sm:p-8 my-2">
      <div
        className="pointer-events-none absolute inset-0"
        style={{
          background:
            "radial-gradient(circle at 30% 25%, rgba(255,255,255,0.92) 0%, rgba(219,234,254,0.85) 38%, rgba(37,99,235,0.45) 78%, rgba(10,27,78,0.9) 100%)",
        }}
      />

      <div className="relative z-10 w-full max-w-lg rounded-3xl border border-white/90 bg-white/95 backdrop-blur-xl p-6 sm:p-8 shadow-2xl shadow-blue-950/20 text-center space-y-5">
        <div className="flex items-center justify-center gap-3">
          <img src="/logo.svg" alt="Logo LacakIn" className="h-10 w-10 rounded-xl shadow-md" />
          <div className="text-left">
            <div className="text-lg font-extrabold tracking-tight text-[#0b1f52] leading-none">
              LacakIn
            </div>
            <div className="text-[11px] font-semibold text-slate-500 mt-0.5">
              Logistics dan Tracking System
            </div>
          </div>
        </div>

        <div className="flex flex-col items-center gap-3">
          <div className={`flex h-16 w-16 items-center justify-center rounded-2xl shadow-inner ${meta.iconWrap}`}>
            <StatusIcon className="h-8 w-8" />
          </div>
          <span className={`inline-flex items-center rounded-full border px-3 py-1 text-[11px] font-extrabold uppercase tracking-wider ${meta.badgeClass}`}>
            {meta.badge}
          </span>
        </div>

        <div className="space-y-2">
          <h1 className="text-xl sm:text-2xl font-extrabold text-slate-900 tracking-tight">
            {meta.title}
          </h1>
          <p className="text-xs sm:text-sm font-medium text-slate-600 leading-relaxed">
            {meta.desc}
          </p>
        </div>

        <div className="rounded-xl border border-slate-200 bg-slate-50 px-3.5 py-2.5 text-left text-[11px] font-mono text-slate-600 break-all">
          <span className="font-sans font-bold text-slate-400 uppercase mr-2">Path:</span>
          {location.pathname}
        </div>

        <div className="flex flex-wrap items-center justify-center gap-2.5 pt-1">
          {isAuthNeeded ? (
            <Link
              to="/login"
              className="inline-flex min-h-[42px] items-center gap-2 rounded-xl bg-gradient-to-r from-[#2563eb] to-[#1d4ed8] hover:from-[#1d4ed8] hover:to-[#1e40af] px-5 py-2.5 text-xs sm:text-sm font-extrabold text-white shadow-lg shadow-blue-600/25 no-underline"
            >
              <FiLogIn className="h-4 w-4" />
              Masuk Akun Pegawai
            </Link>
          ) : (
            <button
              type="button"
              onClick={() => navigate(-1)}
              className="inline-flex min-h-[42px] items-center gap-2 rounded-xl border border-slate-200 bg-white hover:bg-slate-50 px-4 py-2.5 text-xs sm:text-sm font-bold text-slate-700 cursor-pointer"
            >
              <FiArrowLeft className="h-4 w-4" />
              Kembali
            </button>
          )}

          <Link
            to={isAuthenticated ? "/" : "/beranda"}
            className="inline-flex min-h-[42px] items-center gap-2 rounded-xl bg-gradient-to-r from-[#2563eb] to-[#1d4ed8] hover:from-[#1d4ed8] hover:to-[#1e40af] px-5 py-2.5 text-xs sm:text-sm font-extrabold text-white shadow-lg shadow-blue-600/25 no-underline"
          >
            <FiHome className="h-4 w-4" />
            {isAuthenticated ? "Ke Dashboard" : "Ke Beranda"}
          </Link>

          <Link
            to="/lacak"
            className="inline-flex min-h-[42px] items-center gap-2 rounded-xl border border-blue-200 bg-blue-50/80 hover:bg-blue-100/80 px-4 py-2.5 text-xs sm:text-sm font-bold text-blue-700 no-underline"
          >
            <FiSearch className="h-4 w-4" />
            Lacak Resi
          </Link>
        </div>

        <div className="pt-2 border-t border-slate-100 text-[11px] font-semibold text-slate-400">
          LacakIn Security Gateway · PastiIn Sampainya, TenangIn Hatinya.
        </div>
      </div>
    </div>
  );
}
