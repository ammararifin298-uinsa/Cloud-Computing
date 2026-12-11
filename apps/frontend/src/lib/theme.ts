import { useCallback, useEffect, useState } from "react";

export type ThemeMode = "light" | "dark" | "system";

const THEME_KEY = "lacakin_theme";
const THEME_EVENT = "lacakin:theme-changed";

export function getStoredTheme(): ThemeMode {
  if (typeof window === "undefined") return "light";
  const raw = localStorage.getItem(THEME_KEY);
  if (raw === "dark" || raw === "light" || raw === "system") return raw;
  return "light";
}

export function resolveIsDark(mode: ThemeMode): boolean {
  if (mode === "dark") return true;
  if (mode === "light") return false;
  if (typeof window !== "undefined" && window.matchMedia) {
    return window.matchMedia("(prefers-color-scheme: dark)").matches;
  }
  return false;
}

export function applyTheme(mode: ThemeMode): void {
  if (typeof document === "undefined") return;
  const isDark = resolveIsDark(mode);
  document.documentElement.classList.toggle("dark", isDark);
  document.documentElement.style.colorScheme = isDark ? "dark" : "light";
}

export function setStoredTheme(mode: ThemeMode): void {
  if (typeof window === "undefined") return;
  localStorage.setItem(THEME_KEY, mode);
  applyTheme(mode);
  window.dispatchEvent(new CustomEvent(THEME_EVENT, { detail: { mode } }));
}

export function useTheme() {
  const [mode, setMode] = useState<ThemeMode>(() => getStoredTheme());
  const [isDark, setIsDark] = useState<boolean>(() => resolveIsDark(getStoredTheme()));

  useEffect(() => {
    const sync = () => {
      const current = getStoredTheme();
      setMode(current);
      const dark = resolveIsDark(current);
      setIsDark(dark);
      applyTheme(current);
    };

    sync();
    window.addEventListener(THEME_EVENT, sync);

    const mq = window.matchMedia?.("(prefers-color-scheme: dark)");
    const onSystemChange = () => {
      if (getStoredTheme() === "system") sync();
    };
    mq?.addEventListener?.("change", onSystemChange);

    return () => {
      window.removeEventListener(THEME_EVENT, sync);
      mq?.removeEventListener?.("change", onSystemChange);
    };
  }, []);

  const toggle = useCallback(() => {
    const next: ThemeMode = isDark ? "light" : "dark";
    setStoredTheme(next);
  }, [isDark]);

  const changeMode = useCallback((next: ThemeMode) => {
    setStoredTheme(next);
  }, []);

  return { mode, isDark, toggle, setMode: changeMode };
}
