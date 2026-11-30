import React, { useEffect, useRef, useState } from "react";
import { FiCheck, FiMonitor, FiMoon, FiSun } from "react-icons/fi";
import { ThemeMode, useTheme } from "@/lib/theme";

const OPTIONS: Array<{ id: ThemeMode; label: string; icon: React.ComponentType<{ className?: string }> }> = [
  { id: "light", label: "Terang", icon: FiSun },
  { id: "dark", label: "Gelap", icon: FiMoon },
  { id: "system", label: "Ikuti Sistem", icon: FiMonitor },
];

export function ThemeToggle({ variant = "light" }: { variant?: "light" | "dark" }) {
  const { mode, isDark, setMode } = useTheme();
  const [open, setOpen] = useState(false);
  const wrapRef = useRef<HTMLDivElement | null>(null);

  useEffect(() => {
    const onOutside = (e: MouseEvent) => {
      if (wrapRef.current && !wrapRef.current.contains(e.target as Node)) {
        setOpen(false);
      }
    };
    document.addEventListener("mousedown", onOutside);
    return () => document.removeEventListener("mousedown", onOutside);
  }, []);

  const cls =
    variant === "dark"
      ? "inline-flex h-9 w-9 items-center justify-center rounded-xl border border-white/20 bg-white/10 text-white hover:bg-white/20 transition-colors cursor-pointer"
      : "inline-flex h-10 w-10 items-center justify-center rounded-xl border border-slate-200 bg-white text-slate-600 hover:bg-slate-50 transition-colors cursor-pointer";

  const ActiveIcon = mode === "system" ? FiMonitor : isDark ? FiMoon : FiSun;

  return (
    <div className="relative" ref={wrapRef}>
      <button
        type="button"
        onClick={() => setOpen((v) => !v)}
        aria-label="Pilih tema tampilan"
        title="Tema Tampilan (Terang / Gelap / Sistem)"
        className={cls}
      >
        <ActiveIcon
          className={`h-[18px] w-[18px] ${
            isDark ? "text-amber-400" : variant === "dark" ? "text-sky-200" : "text-slate-600"
          }`}
        />
      </button>

      {open && (
        <div className="theme-dropdown absolute right-0 mt-2 w-44 rounded-2xl border border-slate-200 bg-white p-1.5 text-slate-800 shadow-2xl shadow-slate-900/15 z-50">
          <div className="px-2.5 py-1 text-[10.5px] font-extrabold uppercase tracking-wider text-slate-400">
            Tema Tampilan
          </div>
          {OPTIONS.map((opt) => {
            const Icon = opt.icon;
            const active = mode === opt.id;
            return (
              <button
                key={opt.id}
                type="button"
                onClick={() => {
                  setMode(opt.id);
                  setOpen(false);
                }}
                className={`flex w-full items-center justify-between gap-2 rounded-xl px-2.5 py-2 text-xs font-semibold transition-colors cursor-pointer ${
                  active
                    ? "bg-blue-50 text-blue-700 font-bold"
                    : "text-slate-700 hover:bg-slate-50"
                }`}
              >
                <span className="inline-flex items-center gap-2">
                  <Icon className="h-3.5 w-3.5" />
                  {opt.label}
                </span>
                {active && <FiCheck className="h-3.5 w-3.5 text-blue-600" />}
              </button>
            );
          })}
        </div>
      )}
    </div>
  );
}
