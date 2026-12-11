import React from "react";
import { FiAlertTriangle, FiHome, FiRefreshCw } from "react-icons/fi";

interface ErrorBoundaryState {
  hasError: boolean;
  message: string;
}

export default class ErrorBoundary extends React.Component<
  { children: React.ReactNode },
  ErrorBoundaryState
> {
  constructor(props: { children: React.ReactNode }) {
    super(props);
    this.state = { hasError: false, message: "" };
  }

  static getDerivedStateFromError(error: unknown): ErrorBoundaryState {
    const msg = error instanceof Error ? error.message : "Terjadi kesalahan tak terduga pada tampilan.";
    return { hasError: true, message: msg };
  }

  componentDidCatch() {
    /* Handled gracefully by fallback UI */
  }

  render() {
    if (!this.state.hasError) return this.props.children;

    return (
      <div className="min-h-dvh w-full bg-slate-50 flex items-center justify-center px-4 py-10">
        <div className="w-full max-w-[520px] overflow-hidden rounded-2xl border border-slate-200 bg-white shadow-sm">
          <div className="h-1 w-full bg-gradient-to-r from-rose-600 to-rose-700" />
          <div className="flex items-center justify-between gap-3 border-b border-slate-100 px-6 py-4">
            <div className="flex items-center gap-2.5">
              <img src="/logo.svg" alt="Logo LacakIn" className="h-8 w-8 rounded-lg shadow-xs" />
              <div className="leading-tight">
                <div className="text-sm font-extrabold tracking-tight text-[#0b1f52]">LacakIn</div>
                <div className="text-[11px] font-medium text-slate-500">Logistics dan Tracking System</div>
              </div>
            </div>
            <span className="inline-flex items-center rounded-full border border-rose-200 bg-rose-50 px-2.5 py-0.5 text-[11px] font-bold text-rose-800">
              HTTP 500 Client Error
            </span>
          </div>

          <div className="p-6 space-y-5">
            <div className="flex items-start gap-4">
              <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl border border-rose-200 bg-rose-50 text-rose-700">
                <FiAlertTriangle className="h-5 w-5" />
              </div>
              <div className="space-y-1.5">
                <h1 className="text-lg sm:text-xl font-extrabold text-slate-900 tracking-tight leading-snug">
                  Terjadi Kendala pada Tampilan
                </h1>
                <p className="text-xs sm:text-[13px] font-medium text-slate-600 leading-relaxed">
                  Halaman mengalami kesalahan sementara saat memuat komponen. Data Anda di server tetap aman.
                </p>
              </div>
            </div>

            <div className="rounded-xl border border-slate-200/90 bg-slate-50/80 px-3.5 py-2.5 text-xs">
              <div className="font-semibold text-slate-500 mb-0.5">Ringkasan Kendala</div>
              <code className="font-mono text-[11.5px] font-semibold text-slate-800 break-words">
                {this.state.message}
              </code>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5 pt-1">
              <button
                type="button"
                onClick={() => window.location.reload()}
                className="inline-flex min-h-[42px] items-center justify-center gap-2 rounded-xl bg-[#1d4ed8] hover:bg-[#1e40af] px-4 py-2.5 text-xs sm:text-[13px] font-bold text-white shadow-xs transition-colors cursor-pointer"
              >
                <FiRefreshCw className="h-4 w-4" />
                Muat Ulang Halaman
              </button>
              <a
                href="/beranda"
                className="inline-flex min-h-[42px] items-center justify-center gap-2 rounded-xl border border-slate-200 bg-white hover:bg-slate-50 px-4 py-2.5 text-xs sm:text-[13px] font-bold text-slate-700 transition-colors no-underline"
              >
                <FiHome className="h-4 w-4 text-blue-600" />
                Ke Beranda
              </a>
            </div>
          </div>

          <div className="border-t border-slate-100 bg-slate-50/50 px-6 py-3 flex items-center justify-between text-[11px] font-medium text-slate-400">
            <span>LacakIn Logistics</span>
            <span>PastiIn Sampainya, TenangIn Hatinya.</span>
          </div>
        </div>
      </div>
    );
  }
}
