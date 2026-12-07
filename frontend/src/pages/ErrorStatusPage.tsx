import React from "react";
import { Link, useLocation } from "react-router-dom";
import {
  FiHome,
  FiLock,
  FiLogIn,
  FiSearch,
  FiShieldOff,
  FiAlertCircle,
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

  const isAuthNeeded = code === 401 || reason === "unauthenticated";
  const isForbidden = code === 403 && reason === "role";

  const meta = isAuthNeeded
    ? {
        codeText: "401 Unauthorized",
        badgeClass: "bg-amber-50 text-amber-800 border-amber-200",
        accentBar: "from-amber-500 to-amber-600",
        iconWrap: "bg-amber-50 text-amber-700 border-amber-200",
        title: "Autentikasi Pegawai Diperlukan",
        desc: "Halaman internal ini hanya dapat diakses oleh pegawai LacakIn yang telah masuk. Silakan login terlebih dahulu untuk melanjutkan.",
        Icon: FiLock,
      }
    : isForbidden
    ? {
        codeText: "403 Forbidden",
        badgeClass: "bg-rose-50 text-rose-800 border-rose-200",
        accentBar: "from-rose-600 to-rose-700",
        iconWrap: "bg-rose-50 text-rose-700 border-rose-200",
        title: "Akses Role Tidak Diizinkan",
        desc: `Akun ${user?.full_name || "Pegawai"} (${String(user?.role || "").toUpperCase()}) tidak memiliki hak akses untuk membuka halaman ini.`,
        Icon: FiShieldOff,
      }
    : {
        codeText: "404 Not Found",
        badgeClass: "bg-blue-50 text-blue-800 border-blue-200",
        accentBar: "from-[#2563eb] to-[#1e40af]",
        iconWrap: "bg-blue-50 text-blue-700 border-blue-200",
        title: "Halaman Tidak Ditemukan",
        desc: "Alamat atau direktori yang Anda tuju tidak tersedia di sistem LacakIn. Periksa kembali penulisan URL atau gunakan menu navigasi resmi.",
        Icon: FiAlertCircle,
      };

  const StatusIcon = meta.Icon;
  const timeStr = new Date().toLocaleString("id-ID", {
    dateStyle: "medium",
    timeStyle: "short",
  });

  return (
    <div className="min-h-[calc(100dvh-160px)] w-full flex items-center justify-center px-4 py-10">
      <div className="w-full max-w-[520px] overflow-hidden rounded-2xl border border-slate-200 bg-white shadow-sm">
        <div className={`h-1 w-full bg-gradient-to-r ${meta.accentBar}`} />

        {/* Enterprise Header */}
        <div className="flex items-center justify-between gap-3 border-b border-slate-100 px-6 py-4">
          <div className="flex items-center gap-2.5">
            <img src="/logo.svg" alt="Logo LacakIn" className="h-8 w-8 rounded-lg shadow-xs" />
            <div className="leading-tight">
              <div className="text-sm font-extrabold tracking-tight text-[#0b1f52]">LacakIn</div>
              <div className="text-[11px] font-medium text-slate-500">Logistics dan Tracking System</div>
            </div>
          </div>
          <span
            className={`inline-flex items-center rounded-full border px-2.5 py-0.5 text-[11px] font-bold tracking-tight ${meta.badgeClass}`}
          >
            HTTP {meta.codeText}
          </span>
        </div>

        {/* Body */}
        <div className="p-6 space-y-5">
          <div className="flex items-start gap-4">
            <div
              className={`flex h-11 w-11 shrink-0 items-center justify-center rounded-xl border ${meta.iconWrap}`}
            >
              <StatusIcon className="h-5 w-5" />
            </div>
            <div className="space-y-1.5">
              <h1 className="text-lg sm:text-xl font-extrabold text-slate-900 tracking-tight leading-snug">
                {meta.title}
              </h1>
              <p className="text-xs sm:text-[13px] font-medium text-slate-600 leading-relaxed">
                {meta.desc}
              </p>
            </div>
          </div>

          {/* Structured Diagnostic Summary */}
          <div className="rounded-xl border border-slate-200/90 bg-slate-50/80 divide-y divide-slate-200/70 text-xs">
            <div className="flex items-center justify-between gap-4 px-3.5 py-2.5">
              <span className="font-semibold text-slate-500 shrink-0">Alamat Diminta</span>
              <code className="font-mono text-[11.5px] font-semibold text-slate-800 truncate">
                {location.pathname}
              </code>
            </div>
            <div className="flex items-center justify-between gap-4 px-3.5 py-2.5">
              <span className="font-semibold text-slate-500 shrink-0">Waktu Permintaan</span>
              <span className="font-semibold text-slate-700">{timeStr}</span>
            </div>
          </div>

          {/* Clean 2-Button Action Row (No Back Arrow) */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5 pt-1">
            {isAuthNeeded ? (
              <Link
                to="/login"
                className="inline-flex min-h-[42px] items-center justify-center gap-2 rounded-xl bg-[#1d4ed8] hover:bg-[#1e40af] px-4 py-2.5 text-xs sm:text-[13px] font-bold text-white shadow-xs transition-colors no-underline"
              >
                <FiLogIn className="h-4 w-4" />
                Masuk Akun Pegawai
              </Link>
            ) : (
              <Link
                to={isAuthenticated ? "/" : "/beranda"}
                className="inline-flex min-h-[42px] items-center justify-center gap-2 rounded-xl bg-[#1d4ed8] hover:bg-[#1e40af] px-4 py-2.5 text-xs sm:text-[13px] font-bold text-white shadow-xs transition-colors no-underline"
              >
                <FiHome className="h-4 w-4" />
                {isAuthenticated ? "Ke Dashboard" : "Ke Beranda"}
              </Link>
            )}

            <Link
              to={isAuthNeeded ? "/beranda" : "/lacak"}
              className="inline-flex min-h-[42px] items-center justify-center gap-2 rounded-xl border border-slate-200 bg-white hover:bg-slate-50 px-4 py-2.5 text-xs sm:text-[13px] font-bold text-slate-700 transition-colors no-underline"
            >
              {isAuthNeeded ? <FiHome className="h-4 w-4 text-blue-600" /> : <FiSearch className="h-4 w-4 text-blue-600" />}
              {isAuthNeeded ? "Ke Beranda" : "Lacak Resi"}
            </Link>
          </div>
        </div>

        {/* Footer */}
        <div className="border-t border-slate-100 bg-slate-50/50 px-6 py-3 flex items-center justify-between text-[11px] font-medium text-slate-400">
          <span>LacakIn Logistics</span>
          <span>PastiIn Sampainya, TenangIn Hatinya.</span>
        </div>
      </div>
    </div>
  );
}
