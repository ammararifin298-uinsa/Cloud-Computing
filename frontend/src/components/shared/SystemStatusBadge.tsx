import React, { useCallback, useEffect, useRef, useState } from "react";
import { FiActivity, FiCheckCircle, FiDatabase, FiGlobe, FiRefreshCw, FiServer, FiWifiOff } from "react-icons/fi";

interface StatusState {
  internet: boolean;
  server: "checking" | "up" | "down";
  dbWrite: "checking" | "up" | "down";
  dbRead: "checking" | "up" | "down";
  latencyMs: number | null;
  checkedAt: string;
}

export function SystemStatusBadge({
  variant = "light",
  compact = false,
}: {
  variant?: "light" | "dark";
  compact?: boolean;
}) {
  const [open, setOpen] = useState(false);
  const [checking, setChecking] = useState(false);
  const wrapRef = useRef<HTMLDivElement | null>(null);
  const [state, setState] = useState<StatusState>({
    internet: typeof navigator !== "undefined" ? navigator.onLine : true,
    server: "checking",
    dbWrite: "checking",
    dbRead: "checking",
    latencyMs: null,
    checkedAt: "-",
  });

  const checkHealth = useCallback(async () => {
    const online = typeof navigator !== "undefined" ? navigator.onLine : true;
    setChecking(true);
    const t0 = performance.now();
    const controller = new AbortController();
    const timeoutId = setTimeout(() => controller.abort(), 4500);

    try {
      const res = await fetch("/api/health", {
        method: "GET",
        cache: "no-store",
        signal: controller.signal,
      });
      const elapsed = Math.max(1, Math.round(performance.now() - t0));
      let body: { db_read?: string; db_write?: string; status?: string } = {};
      try {
        body = await res.json();
      } catch {
        body = {};
      }
      setState({
        internet: online,
        server: res.ok || res.status === 503 ? "up" : "down",
        dbWrite: body.db_write === "up" ? "up" : "down",
        dbRead: body.db_read === "up" ? "up" : "down",
        latencyMs: elapsed,
        checkedAt: new Date().toLocaleTimeString("id-ID", {
          hour: "2-digit",
          minute: "2-digit",
          second: "2-digit",
        }),
      });
    } catch {
      setState({
        internet: online,
        server: "down",
        dbWrite: "down",
        dbRead: "down",
        latencyMs: null,
        checkedAt: new Date().toLocaleTimeString("id-ID", {
          hour: "2-digit",
          minute: "2-digit",
          second: "2-digit",
        }),
      });
    } finally {
      clearTimeout(timeoutId);
      setChecking(false);
    }
  }, []);

  useEffect(() => {
    checkHealth();
    const interval = setInterval(checkHealth, 30000);
    const onOnline = () => checkHealth();
    const onOffline = () =>
      setState((prev) => ({
        ...prev,
        internet: false,
        checkedAt: new Date().toLocaleTimeString("id-ID", {
          hour: "2-digit",
          minute: "2-digit",
          second: "2-digit",
        }),
      }));

    window.addEventListener("online", onOnline);
    window.addEventListener("offline", onOffline);
    return () => {
      clearInterval(interval);
      window.removeEventListener("online", onOnline);
      window.removeEventListener("offline", onOffline);
    };
  }, [checkHealth]);

  useEffect(() => {
    const onClickOutside = (e: MouseEvent) => {
      if (wrapRef.current && !wrapRef.current.contains(e.target as Node)) {
        setOpen(false);
      }
    };
    document.addEventListener("mousedown", onClickOutside);
    return () => document.removeEventListener("mousedown", onClickOutside);
  }, []);

  const allUp =
    state.internet &&
    state.server === "up" &&
    state.dbWrite === "up" &&
    state.dbRead === "up";
  const isDown = !state.internet || state.server === "down";
  const isChecking = state.server === "checking";

  const dotColor = isChecking
    ? "bg-slate-400"
    : isDown
      ? "bg-rose-500"
      : allUp
        ? "bg-emerald-500"
        : "bg-amber-500";

  const label = isChecking
    ? "Memeriksa..."
    : !state.internet
      ? "Offline"
      : state.server === "down"
        ? "Server Terputus"
        : allUp
          ? compact
            ? "Online"
            : "Sistem Online"
          : "Mode Terbatas";

  const pillCls =
    variant === "dark"
      ? isDown
        ? "border-rose-400/40 bg-rose-500/20 text-rose-100 hover:bg-rose-500/30"
        : allUp
          ? "border-emerald-400/35 bg-emerald-500/15 text-emerald-100 hover:bg-emerald-500/25"
          : "border-amber-400/35 bg-amber-500/15 text-amber-100 hover:bg-amber-500/25"
      : isDown
        ? "border-rose-200 bg-rose-50 text-rose-700 hover:bg-rose-100/80"
        : allUp
          ? "border-emerald-200 bg-emerald-50 text-emerald-700 hover:bg-emerald-100/80"
          : "border-amber-200 bg-amber-50 text-amber-700 hover:bg-amber-100/80";

  const statusTag = (ok: boolean, pending = false) => {
    if (pending) {
      return (
        <span className="rounded-full bg-slate-100 px-2 py-0.5 text-[10.5px] font-bold text-slate-600">
          Memeriksa
        </span>
      );
    }
    return ok ? (
      <span className="inline-flex items-center gap-1 rounded-full bg-emerald-50 px-2 py-0.5 text-[10.5px] font-bold text-emerald-700">
        <FiCheckCircle className="h-3 w-3" />
        Terhubung
      </span>
    ) : (
      <span className="inline-flex items-center gap-1 rounded-full bg-rose-50 px-2 py-0.5 text-[10.5px] font-bold text-rose-700">
        <FiWifiOff className="h-3 w-3" />
        Terputus
      </span>
    );
  };

  return (
    <div className="relative" ref={wrapRef}>
      <button
        type="button"
        onClick={() => setOpen((v) => !v)}
        title="Status koneksi Internet, Server API, dan Database"
        className={`inline-flex h-10 w-10 sm:w-auto items-center justify-center gap-2 rounded-xl border sm:px-3 text-xs font-bold transition-colors cursor-pointer whitespace-nowrap ${pillCls}`}
      >
        <span className="relative flex h-2 w-2">
          {allUp && !isChecking && (
            <span className="absolute inline-flex h-full w-full animate-ping rounded-full bg-emerald-400 opacity-75" />
          )}
          <span className={`relative inline-flex h-2 w-2 rounded-full ${dotColor}`} />
        </span>
        <span className={compact ? "hidden xl:inline" : "hidden sm:inline"}>{label}</span>
        {state.latencyMs !== null && !compact && (
          <span className="hidden xl:inline text-[10.5px] opacity-75 font-semibold">
            {state.latencyMs} ms
          </span>
        )}
      </button>

      {open && (
        <div className="absolute right-0 mt-2 w-[285px] rounded-2xl border border-slate-200 bg-white text-slate-900 shadow-2xl shadow-slate-900/15 z-50 overflow-hidden">
          <div className="flex items-center justify-between px-4 py-3 border-b border-slate-100 bg-slate-50/80">
            <div className="flex items-center gap-2 text-xs font-extrabold text-slate-900">
              <FiActivity className="h-4 w-4 text-blue-600" />
              Status Koneksi Sistem
            </div>
            <button
              type="button"
              onClick={checkHealth}
              disabled={checking}
              className="inline-flex items-center gap-1 text-[11px] font-bold text-blue-600 hover:underline cursor-pointer disabled:opacity-50"
            >
              <FiRefreshCw className={`h-3 w-3 ${checking ? "animate-spin" : ""}`} />
              Periksa
            </button>
          </div>

          <div className="p-3.5 space-y-2.5 text-xs">
            <div className="flex items-center justify-between gap-2">
              <span className="inline-flex items-center gap-2 font-semibold text-slate-700">
                <FiGlobe className="h-3.5 w-3.5 text-slate-400" />
                Internet
              </span>
              {statusTag(state.internet)}
            </div>

            <div className="flex items-center justify-between gap-2">
              <span className="inline-flex items-center gap-2 font-semibold text-slate-700">
                <FiServer className="h-3.5 w-3.5 text-slate-400" />
                Server API {state.latencyMs !== null ? `(${state.latencyMs} ms)` : ""}
              </span>
              {statusTag(state.server === "up", isChecking)}
            </div>

            <div className="flex items-center justify-between gap-2">
              <span className="inline-flex items-center gap-2 font-semibold text-slate-700">
                <FiDatabase className="h-3.5 w-3.5 text-slate-400" />
                Database Utama
              </span>
              {statusTag(state.dbWrite === "up", isChecking)}
            </div>

            <div className="flex items-center justify-between gap-2">
              <span className="inline-flex items-center gap-2 font-semibold text-slate-700">
                <FiDatabase className="h-3.5 w-3.5 text-slate-400" />
                Database Replika
              </span>
              {statusTag(state.dbRead === "up", isChecking)}
            </div>
          </div>

          <div className="px-4 py-2 border-t border-slate-100 bg-slate-50/70 flex items-center justify-between text-[10.5px] text-slate-500 font-medium">
            <span>Mode Produksi (HA)</span>
            <span>Update: {state.checkedAt}</span>
          </div>
        </div>
      )}
    </div>
  );
}
