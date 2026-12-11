import React, { useEffect } from "react";
import { AnimatePresence, motion } from "motion/react";
import { FiX } from "react-icons/fi";
import { cn } from "@/lib/utils";

interface SheetProps {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  side?: "left" | "right";
  title?: string;
  children: React.ReactNode;
  className?: string;
  darkHeader?: boolean;
  hideHeader?: boolean;
}

export function Sheet({
  open,
  onOpenChange,
  side = "right",
  title = "Menu",
  children,
  className,
  darkHeader = false,
  hideHeader = false,
}: SheetProps) {
  useEffect(() => {
    if (!open) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") onOpenChange(false);
    };
    document.body.style.overflow = "hidden";
    window.addEventListener("keydown", onKey);
    return () => {
      document.body.style.overflow = "";
      window.removeEventListener("keydown", onKey);
    };
  }, [open, onOpenChange]);

  const initialX = side === "right" ? "100%" : "-100%";

  return (
    <AnimatePresence>
      {open && (
        <div className="fixed inset-0 z-50 flex" role="dialog" aria-modal="true" aria-label={title}>
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: 0.2 }}
            onClick={() => onOpenChange(false)}
            className="fixed inset-0 bg-slate-900/50 backdrop-blur-xs"
          />

          <motion.div
            initial={{ x: initialX }}
            animate={{ x: 0 }}
            exit={{ x: initialX }}
            transition={{ type: "spring", stiffness: 360, damping: 34 }}
            className={cn(
              "relative z-10 flex h-dvh w-[min(276px,78vw)] flex-col bg-card text-card-foreground shadow-2xl border-border",
              side === "right" ? "ml-auto border-l" : "mr-auto border-r",
              className
            )}
          >
            {!hideHeader && (
              <div
                className={cn(
                  "flex items-center justify-between border-b px-5 py-3.5",
                  darkHeader
                    ? "bg-[#0f2354] border-white/10 text-white"
                    : "border-border text-foreground"
                )}
              >
                <span
                  className={cn(
                    "text-base font-extrabold tracking-tight",
                    darkHeader ? "text-white" : "text-foreground"
                  )}
                >
                  {title}
                </span>
                <button
                  type="button"
                  onClick={() => onOpenChange(false)}
                  aria-label="Tutup menu"
                  className={cn(
                    "inline-flex h-10 w-10 items-center justify-center rounded-xl border cursor-pointer transition-colors",
                    darkHeader
                      ? "border-white/15 bg-white/10 text-white hover:bg-white/20"
                      : "border-border bg-muted/60 text-foreground hover:bg-muted"
                  )}
                >
                  <FiX className="h-5 w-5" />
                </button>
              </div>
            )}
            <div className={cn("flex-1 overflow-y-auto", hideHeader ? "p-0" : "p-5")}>{children}</div>
          </motion.div>
        </div>
      )}
    </AnimatePresence>
  );
}
