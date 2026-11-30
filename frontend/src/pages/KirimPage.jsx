import React, { useEffect, useState } from "react";
import { Link, useLocation } from "react-router-dom";
import { motion } from "motion/react";
import {
  FiAlertTriangle,
  FiBox,
  FiCheck,
  FiCheckCircle,
  FiClock,
  FiCopy,
  FiCreditCard,
  FiExternalLink,
  FiHome,
  FiInfo,
  FiMapPin,
  FiPhone,
  FiPlus,
  FiPrinter,
  FiShield,
  FiTag,
  FiTruck,
  FiUser,
  FiUsers,
  FiXCircle,
} from "react-icons/fi";
import { ResiBarcode } from "@/components/shared/ResiBarcode";
import { DummyPaymentModal, usePaymentCountdown } from "@/components/shared/DummyPaymentModal";
import { useAuth } from "../context/AuthContext.jsx";
import { apiFetch, formatRupiah, generateIdempotencyKey } from "../lib/api.js";

const EMPTY = {
  sender_name: "",
  sender_phone: "",
  sender_address: "",
  origin_city_id: "",
  origin_district_id: "",
  origin_village_id: "",
  origin_rt: "",
  origin_rw: "",
  origin_postal_code: "",
  receiver_name: "",
  receiver_phone: "",
  receiver_address: "",
  dest_city_id: "",
  dest_district_id: "",
  dest_village_id: "",
  dest_rt: "",
  dest_rw: "",
  dest_postal_code: "",
  service_code: "REG",
  package_type: "Umum",
  weight_kg: "1",
  length_cm: "20",
  width_cm: "15",
  height_cm: "10",
  declared_value: "0",
  use_insurance: false,
  payment_status: "PAID",
  channel: "LOKET",
};

export default function KirimPage() {
  const { isAuthenticated, showToast } = useAuth();
  const locationState = useLocation().state;
  const [ref, setRef] = useState({ cities: [], services: [] });
  const [originDistricts, setOriginDistricts] = useState([]);
  const [originVillages, setOriginVillages] = useState([]);
  const [destDistricts, setDestDistricts] = useState([]);
  const [destVillages, setDestVillages] = useState([]);
  const [form, setForm] = useState(() => ({
    ...EMPTY,
    ...(locationState || {}),
    payment_status: isAuthenticated ? "PAID" : "ONLINE_QRIS",
    channel: isAuthenticated ? "LOKET" : "ONLINE",
  }));
  const [quote, setQuote] = useState(null);
  const [created, setCreated] = useState(null);
  const [payModalOpen, setPayModalOpen] = useState(false);
  const [payTab, setPayTab] = useState("qris");
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  const [idem, setIdem] = useState(generateIdempotencyKey);
  const [copied, setCopied] = useState(false);

  const isCreatedUnpaid = Boolean(
    created &&
      created.shipment?.payment_status === "UNPAID" &&
      created.shipment?.current_status === "BOOKED"
  );
  const { mmss: createdCountdownMmss, expired: createdPaymentExpired } = usePaymentCountdown(
    created?.shipment?.code,
    created?.shipment?.updated_at,
    isCreatedUnpaid
  );

  useEffect(() => {
    if (!isCreatedUnpaid || !createdPaymentExpired || !created?.shipment?.code) return;
    let active = true;
    apiFetch(`/api/orders/${encodeURIComponent(created.shipment.code)}/expire`, {
      method: "POST",
    })
      .catch(() => {})
      .finally(() => {
        if (!active) return;
        setPayModalOpen(false);
        setCreated((prev) =>
          prev
            ? {
                ...prev,
                shipment: {
                  ...prev.shipment,
                  current_status: "BATAL",
                },
                assigned_courier: null,
              }
            : prev
        );
        showToast("Waktu pembayaran 15 menit habis. Pesanan otomatis dibatalkan dan tidak dipickup.", "error");
      });
    return () => {
      active = false;
    };
  }, [isCreatedUnpaid, createdPaymentExpired, created?.shipment?.code, showToast]);

  const copyResi = async (code) => {
    if (!code) return;
    try {
      await navigator.clipboard.writeText(code);
    } catch {
      const ta = document.createElement("textarea");
      ta.value = code;
      ta.style.position = "fixed";
      ta.style.opacity = "0";
      document.body.appendChild(ta);
      ta.select();
      document.execCommand("copy");
      document.body.removeChild(ta);
    }
    setCopied(true);
    showToast(`Nomor resi ${code} berhasil disalin`, "success");
    setTimeout(() => setCopied(false), 2000);
  };

  const set = (k) => (e) =>
    setForm((prev) => ({
      ...prev,
      [k]: e.target.type === "checkbox" ? e.target.checked : e.target.value,
    }));

  useEffect(() => {
    apiFetch("/api/reference")
      .then((data) => {
        setRef(data);
        const cities = data.cities || [];
        if (cities.length >= 2) {
          const sby = cities.find((c) => c.name.toLowerCase().includes("surabaya")) || cities[0];
          const sda = cities.find((c) => c.name.toLowerCase().includes("sidoarjo")) || cities[1];
          setForm((prev) => ({
            ...prev,
            origin_city_id: prev.origin_city_id || String(sby.id),
            dest_city_id: prev.dest_city_id || String(sda.id),
          }));
        }
      })
      .catch((e) => setError(e.message));
  }, []);

  useEffect(() => {
    if (!form.origin_city_id) {
      setOriginDistricts([]);
      return;
    }
    apiFetch(`/api/reference/districts?city_id=${encodeURIComponent(form.origin_city_id)}`)
      .then((list) => setOriginDistricts(Array.isArray(list) ? list : []))
      .catch(() => setOriginDistricts([]));
  }, [form.origin_city_id]);

  useEffect(() => {
    if (!form.origin_district_id) {
      setOriginVillages([]);
      return;
    }
    apiFetch(`/api/reference/villages?district_id=${encodeURIComponent(form.origin_district_id)}`)
      .then((list) => setOriginVillages(Array.isArray(list) ? list : []))
      .catch(() => setOriginVillages([]));
  }, [form.origin_district_id]);

  useEffect(() => {
    if (!form.dest_city_id) {
      setDestDistricts([]);
      return;
    }
    apiFetch(`/api/reference/districts?city_id=${encodeURIComponent(form.dest_city_id)}`)
      .then((list) => setDestDistricts(Array.isArray(list) ? list : []))
      .catch(() => setDestDistricts([]));
  }, [form.dest_city_id]);

  useEffect(() => {
    if (!form.dest_district_id) {
      setDestVillages([]);
      return;
    }
    apiFetch(`/api/reference/villages?district_id=${encodeURIComponent(form.dest_district_id)}`)
      .then((list) => setDestVillages(Array.isArray(list) ? list : []))
      .catch(() => setDestVillages([]));
  }, [form.dest_district_id]);

  const buildPayload = () => ({
    ...form,
    origin_city_id: Number(form.origin_city_id),
    origin_district_id: form.origin_district_id ? Number(form.origin_district_id) : null,
    origin_village_id: form.origin_village_id ? Number(form.origin_village_id) : null,
    dest_city_id: Number(form.dest_city_id),
    dest_district_id: form.dest_district_id ? Number(form.dest_district_id) : null,
    dest_village_id: form.dest_village_id ? Number(form.dest_village_id) : null,
    weight_kg: Number(form.weight_kg),
    length_cm: Number(form.length_cm || 0),
    width_cm: Number(form.width_cm || 0),
    height_cm: Number(form.height_cm || 0),
    declared_value: Number(form.declared_value || 0),
  });

  const isPhoneValid = (val) => /^(\+62|62|0)8\d{7,12}$/.test(String(val || "").trim());

  useEffect(() => {
    if (!form.origin_city_id || !form.dest_city_id || !Number(form.weight_kg)) return;
    let live = true;
    const t = setTimeout(() => {
      const b = buildPayload();
      apiFetch("/api/tariffs/quote", {
        method: "POST",
        body: {
          origin_city_id: b.origin_city_id,
          dest_city_id: b.dest_city_id,
          origin_district_id: b.origin_district_id,
          dest_district_id: b.dest_district_id,
          service_code: b.service_code,
          package_type: b.package_type,
          weight_kg: b.weight_kg,
          length_cm: b.length_cm,
          width_cm: b.width_cm,
          height_cm: b.height_cm,
          declared_value: b.declared_value,
          use_insurance: b.use_insurance,
        },
      })
        .then((r) => {
          if (!live) return;
          setQuote(r.quotes?.[0] || null);
          setError("");
        })
        .catch((err) => {
          if (!live) return;
          setQuote(null);
          if (err?.message) setError(err.message);
        });
    }, 280);
    return () => {
      live = false;
      clearTimeout(t);
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [
    form.origin_city_id,
    form.dest_city_id,
    form.origin_district_id,
    form.dest_district_id,
    form.service_code,
    form.package_type,
    form.weight_kg,
    form.length_cm,
    form.width_cm,
    form.height_cm,
    form.declared_value,
    form.use_insurance,
  ]);

  const submit = async (e) => {
    e.preventDefault();
    if (!isPhoneValid(form.sender_phone)) {
      const msg = "Nomor HP pengirim tidak valid. Wajib diawali 08, 628, atau +628 (10-15 digit).";
      setError(msg);
      showToast(msg, "error");
      return;
    }
    if (!isPhoneValid(form.receiver_phone)) {
      const msg = "Nomor HP penerima tidak valid. Wajib diawali 08, 628, atau +628 (10-15 digit).";
      setError(msg);
      showToast(msg, "error");
      return;
    }
    setBusy(true);
    setError("");
    try {
      const endpoint = isAuthenticated ? "/api/orders" : "/api/orders/public";
      const selectedPayMode = form.payment_status;
      const wantsOnlineGateway =
        selectedPayMode === "ONLINE_QRIS" ||
        selectedPayMode === "ONLINE_VA" ||
        selectedPayMode === "ONLINE_GATEWAY";
      const chosenTab = selectedPayMode === "ONLINE_VA" ? "va" : "qris";
      const payload = buildPayload();
      if (wantsOnlineGateway) {
        payload.payment_status = "UNPAID";
      }
      if (!isAuthenticated) {
        payload.channel = "ONLINE";
        payload.payment_status = payload.payment_status === "COD" ? "COD" : "UNPAID";
      }
      const out = await apiFetch(endpoint, {
        method: "POST",
        body: payload,
        idempotencyKey: idem,
      });
      setCreated({
        ...out,
        submitted_form: payload,
        selected_payment_channel:
          selectedPayMode === "ONLINE_VA"
            ? "Virtual Account"
            : selectedPayMode === "ONLINE_QRIS"
            ? "QRIS"
            : null,
      });
      if (wantsOnlineGateway || (!isAuthenticated && payload.payment_status === "UNPAID")) {
        setPayTab(chosenTab);
        setPayModalOpen(true);
      }
      setIdem(generateIdempotencyKey());
      setForm((prev) => ({
        ...EMPTY,
        origin_city_id: prev.origin_city_id,
        dest_city_id: prev.dest_city_id,
        payment_status: isAuthenticated ? "PAID" : "ONLINE_QRIS",
        channel: isAuthenticated ? "LOKET" : "ONLINE",
      }));
      showToast(`Resi berhasil diterbitkan: ${out.shipment.code}`, "success");
      window.scrollTo({ top: 0, behavior: "smooth" });
    } catch (err) {
      setError(err.message);
    } finally {
      setBusy(false);
    }
  };

  const inputWithIcon = (IconComp, props) => (
    <div className="relative">
      <IconComp className="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-slate-400" />
      <input
        {...props}
        className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 pl-10 pr-3 text-sm text-slate-800 placeholder:text-slate-400 focus:border-blue-500 focus:bg-white focus:outline-none focus:ring-2 focus:ring-blue-500/15"
      />
    </div>
  );

  return (
    <motion.div
      initial={{ opacity: 0, y: 8 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.25 }}
      className="space-y-5"
    >
      {/* Breadcrumb & Header */}
      <div>
        <div className="flex items-center gap-1.5 text-xs font-semibold text-slate-400 mb-2">
          <Link to="/" className="hover:text-blue-600 inline-flex items-center text-slate-500 no-underline">
            <FiHome className="h-3.5 w-3.5" />
          </Link>
          <span>/</span>
          <span>Operasional</span>
          <span>/</span>
          <span className="text-slate-700 font-bold">Buat Pesanan Pengiriman</span>
        </div>

        <div className="flex items-center gap-3.5">
          <div className="grid h-12 w-12 shrink-0 place-items-center rounded-2xl bg-blue-100/80 text-blue-700 shadow-xs">
            <FiBox className="h-6 w-6" />
          </div>
          <div>
            <h1 className="text-xl sm:text-2xl font-extrabold tracking-tight text-slate-900">
              Buat Pesanan Pengiriman
            </h1>
            <p className="text-xs sm:text-sm text-slate-500">
              Lengkapi informasi pengirim, penerima, dan paket untuk menerbitkan nomor resi.
            </p>
          </div>
        </div>
      </div>

      {/* Created Order Result Card with Auto-Generated Code128 Barcode */}
      {created && (
        <div
          className={`rounded-2xl border p-5 sm:p-6 shadow-xs ${
            created.shipment.current_status === "BATAL"
              ? "border-rose-200 bg-rose-50/90"
              : created.shipment.payment_status === "UNPAID"
              ? "border-amber-200 bg-amber-50/80"
              : "border-emerald-200 bg-emerald-50/90"
          }`}
        >
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-5 items-center">
            <div className="lg:col-span-7 space-y-3 min-w-0">
              <div className="flex flex-wrap items-center gap-2">
                {created.shipment.current_status === "BATAL" ? (
                  <div className="inline-flex items-center gap-1.5 rounded-full bg-rose-100 border border-rose-200 px-3 py-1 text-[11px] font-extrabold uppercase tracking-wide text-rose-800">
                    <FiXCircle className="h-3.5 w-3.5 text-rose-600" />
                    Pesanan Dibatalkan (15 Menit Habis)
                  </div>
                ) : (
                  <div className="inline-flex items-center gap-1.5 rounded-full bg-emerald-100 border border-emerald-200 px-3 py-1 text-[11px] font-extrabold uppercase tracking-wide text-emerald-800">
                    <FiCheckCircle className="h-3.5 w-3.5 text-emerald-600" />
                    Pesanan Berhasil Diterbitkan
                  </div>
                )}

                <span
                  className={`inline-flex items-center gap-1.5 rounded-full border px-3 py-1 text-[11px] font-extrabold ${
                    created.shipment.current_status === "BATAL"
                      ? "bg-rose-100 border-rose-200 text-rose-800"
                      : created.shipment.payment_status === "UNPAID"
                      ? "bg-amber-100 border-amber-300 text-amber-900"
                      : created.shipment.current_status === "BOOKED"
                      ? "bg-blue-50 border-blue-200 text-blue-800"
                      : "bg-emerald-100 border-emerald-200 text-emerald-800"
                  }`}
                >
                  {created.shipment.current_status === "BATAL"
                    ? "Dibatalkan Otomatis"
                    : created.shipment.payment_status === "UNPAID"
                    ? "Menunggu Pembayaran Online"
                    : created.shipment.current_status === "BOOKED"
                    ? "Menunggu Penjemputan Kurir"
                    : "Telah Diterima di Gerai Asal"}
                </span>

                {isCreatedUnpaid && (
                  <span className="inline-flex items-center gap-1.5 rounded-full bg-amber-600 px-3 py-1 text-[11px] font-extrabold text-white shadow-2xs">
                    <FiClock className="h-3.5 w-3.5" />
                    Batas Bayar: <span className="mono">{createdCountdownMmss}</span>
                  </span>
                )}
              </div>

              <div className="flex items-center justify-between gap-2.5 rounded-xl border border-emerald-200/80 bg-white px-3.5 py-2.5 shadow-2xs">
                <div className="min-w-0">
                  <div className="text-[10px] font-bold uppercase tracking-wider text-slate-400">Nomor Resi</div>
                  <div className="mono text-lg sm:text-2xl font-extrabold tracking-tight text-slate-900 truncate">
                    {created.shipment.code}
                  </div>
                </div>
                <button
                  type="button"
                  onClick={() => copyResi(created.shipment.code)}
                  className={`inline-flex h-9 shrink-0 items-center gap-1.5 rounded-lg border px-3 text-xs font-bold transition-colors cursor-pointer ${
                    copied
                      ? "border-emerald-400 bg-emerald-600 text-white"
                      : "border-slate-200 bg-slate-50 text-slate-800 hover:bg-slate-100"
                  }`}
                >
                  {copied ? <FiCheck className="h-3.5 w-3.5" /> : <FiCopy className="h-3.5 w-3.5" />}
                  {copied ? "Tersalin" : "Salin Resi"}
                </button>
              </div>

              <div className="grid grid-cols-3 gap-2 text-xs">
                <div className="rounded-xl bg-white/95 border border-slate-200/80 px-3 py-2">
                  <div className="text-[10px] font-bold uppercase tracking-wide text-slate-400">Rute</div>
                  <div className="font-bold text-slate-800 truncate mt-0.5">
                    {created.origin_city} → {created.dest_city}
                  </div>
                </div>
                <div className="rounded-xl bg-white/95 border border-slate-200/80 px-3 py-2">
                  <div className="text-[10px] font-bold uppercase tracking-wide text-slate-400">Layanan</div>
                  <div className="font-bold text-slate-800 truncate mt-0.5">
                    {created.quote.service_name}
                  </div>
                </div>
                <div className="rounded-xl bg-white/95 border border-slate-200/80 px-3 py-2">
                  <div className="text-[10px] font-bold uppercase tracking-wide text-slate-400">Total Biaya</div>
                  <div className="font-extrabold text-blue-700 truncate mt-0.5">
                    {formatRupiah(created.shipment.total_cost)}
                  </div>
                </div>
              </div>

              <div className="flex items-center gap-2 rounded-xl bg-white/95 border border-slate-200/80 px-3.5 py-2 text-xs font-bold text-slate-800">
                <FiCreditCard className="h-3.5 w-3.5 shrink-0 text-emerald-600" />
                <span className="truncate">
                  {created.shipment.current_status === "BATAL"
                    ? "Pembayaran Kedaluwarsa (Pesanan Dibatalkan)"
                    : created.shipment.payment_status === "PAID"
                    ? created.payment_method
                      ? `Lunas via ${created.payment_method} (${created.payment_ref})`
                      : "Pembayaran Lunas di Loket Gerai"
                    : created.shipment.payment_status === "COD"
                    ? "COD (Bayar Tunai oleh Penerima Saat Paket Tiba)"
                    : created.selected_payment_channel
                    ? `Menunggu Pembayaran Online via ${created.selected_payment_channel}`
                    : "Menunggu Pembayaran Online"}
                </span>
              </div>

              {created.shipment.current_status === "BATAL" ? (
                <div className="rounded-xl border border-rose-200 bg-white/90 px-3.5 py-2.5 text-xs text-rose-800 flex items-center gap-2 font-semibold">
                  <FiAlertTriangle className="h-4 w-4 text-rose-600 shrink-0" />
                  <span>
                    Pesanan tidak dibayar dalam 15 menit sehingga otomatis dibatalkan oleh sistem dan tidak ditugaskan ke kurir pickup.
                  </span>
                </div>
              ) : created.assigned_courier && created.shipment.current_status === "BOOKED" ? (
                <div className="rounded-xl border border-emerald-200/90 bg-white/95 p-3 text-xs text-emerald-950 space-y-1">
                  <div className="flex items-center justify-between gap-2">
                    <span className="inline-flex items-center gap-1.5 font-bold text-emerald-800">
                      <FiTruck className="h-3.5 w-3.5 text-emerald-600 shrink-0" />
                      Kurir Penjemputan ({created.origin_city})
                    </span>
                    <span className="mono text-[11px] font-bold text-emerald-700">
                      {created.assigned_courier.employee_code}
                    </span>
                  </div>
                  <div className="flex flex-wrap items-center gap-x-2 gap-y-0.5">
                    <span className="font-extrabold text-slate-900">{created.assigned_courier.full_name}</span>
                    <span className="text-slate-400">·</span>
                    <span className="text-slate-700 font-semibold">{created.assigned_courier.vehicle_type}</span>
                    {created.assigned_courier.phone && (
                      <>
                        <span className="text-slate-400">·</span>
                        <span className="mono text-slate-700">{created.assigned_courier.phone}</span>
                      </>
                    )}
                  </div>
                  <div className="text-[11px] text-emerald-700 font-semibold">
                    Akan menjemput paket menuju Gerai {created.origin_city}
                  </div>
                </div>
              ) : (
                created.shipment.payment_status === "UNPAID" && (
                  <div className="rounded-xl border border-amber-200 bg-white/90 px-3.5 py-2.5 text-xs text-amber-900 flex items-center gap-2 font-semibold">
                    <FiClock className="h-4 w-4 text-amber-600 shrink-0" />
                    <span>
                      Kurir wilayah {created.origin_city} akan otomatis ditugaskan setelah pembayaran online selesai.
                    </span>
                  </div>
                )
              )}

              <div className="pt-0.5 grid grid-cols-2 gap-2.5">
                {isCreatedUnpaid && (
                  <>
                    <button
                      type="button"
                      onClick={() => {
                        setPayTab("qris");
                        setPayModalOpen(true);
                      }}
                      className="inline-flex min-h-[42px] items-center justify-center gap-1.5 rounded-xl bg-blue-600 px-3 text-xs font-bold text-white shadow-xs hover:bg-blue-700 cursor-pointer"
                    >
                      <FiCreditCard className="h-3.5 w-3.5 shrink-0" />
                      <span>Bayar QRIS ({createdCountdownMmss})</span>
                    </button>
                    <button
                      type="button"
                      onClick={() => {
                        setPayTab("va");
                        setPayModalOpen(true);
                      }}
                      className="inline-flex min-h-[42px] items-center justify-center gap-1.5 rounded-xl border border-blue-300 bg-white px-3 text-xs font-bold text-blue-700 shadow-xs hover:bg-blue-50 cursor-pointer"
                    >
                      <FiCreditCard className="h-3.5 w-3.5 shrink-0" />
                      <span>Bayar via VA</span>
                    </button>
                  </>
                )}
                <Link
                  to={`/lacak?code=${encodeURIComponent(created.shipment.code)}`}
                  className="inline-flex min-h-[42px] items-center justify-center gap-1.5 rounded-xl bg-emerald-600 px-4 text-xs font-bold text-white shadow-xs hover:bg-emerald-700 no-underline"
                >
                  <FiExternalLink className="h-3.5 w-3.5 shrink-0" />
                  <span>Lihat Pelacakan</span>
                </Link>
                <button
                  type="button"
                  onClick={() => setCreated(null)}
                  className="inline-flex min-h-[42px] items-center justify-center gap-1.5 rounded-xl border border-slate-300 bg-white px-4 text-xs font-bold text-slate-800 hover:bg-slate-100 cursor-pointer"
                >
                  <FiPlus className="h-3.5 w-3.5 shrink-0" />
                  <span>Buat Pesanan Baru</span>
                </button>
              </div>
            </div>
            <div className="lg:col-span-5 w-full">
              <ResiBarcode
              code={created.shipment.code}
              originCity={created.origin_city}
              destCity={created.dest_city}
              serviceCode={created.shipment.service_code}
              packageType={created.shipment.package_type || created.submitted_form?.package_type}
              senderName={created.submitted_form?.sender_name}
              senderPhone={created.submitted_form?.sender_phone}
              senderAddress={created.submitted_form?.sender_address}
              receiverName={created.submitted_form?.receiver_name}
              receiverPhone={created.submitted_form?.receiver_phone}
              receiverAddress={created.submitted_form?.receiver_address}
              weightKg={created.shipment.chargeable_weight_kg || created.submitted_form?.weight_kg}
              totalCost={created.shipment.total_cost}
              paymentStatus={created.shipment.payment_status}
              channel={created.shipment.channel}
              createdAt={created.shipment.updated_at}
              showPrint
            />
            </div>
          </div>

          <DummyPaymentModal
            open={payModalOpen}
            onClose={() => setPayModalOpen(false)}
            code={created.shipment.code}
            totalCost={created.shipment.total_cost}
            serviceName={created.quote?.service_name}
            originCity={created.origin_city}
            destCity={created.dest_city}
            initialTab={payTab}
            createdAt={created.shipment.updated_at}
            onSuccess={(res) => {
              setCreated((prev) =>
                prev
                  ? {
                      ...prev,
                      shipment: { ...prev.shipment, ...(res.shipment || {}), payment_status: "PAID" },
                      assigned_courier: res.assigned_courier || prev.assigned_courier,
                      payment_ref: res.payment_ref,
                      payment_method: res.payment_method,
                    }
                  : prev
              );
              showToast(`Pembayaran Lunas via ${res.payment_method}. Kurir penjemputan telah ditugaskan.`, "success");
            }}
          />
        </div>
      )}

      {/* Main 12-Col Form */}
      <form onSubmit={submit} className="grid grid-cols-1 lg:grid-cols-12 gap-5 items-start">
        {/* Left 7 Cols: Pengirim & Penerima */}
        <div className="lg:col-span-7 space-y-5">
          {/* Card 1: Informasi Pengirim */}
          <div className="rounded-2xl border border-slate-200/80 bg-white p-5 sm:p-6 shadow-xs space-y-4">
            <div className="flex items-center gap-3 pb-3 border-b border-slate-100">
              <div className="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-blue-50 text-blue-600">
                <FiUser className="h-5 w-5" />
              </div>
              <div>
                <h2 className="text-base font-extrabold text-slate-900">Informasi Pengirim</h2>
                <p className="text-xs text-slate-500">Data pihak yang mengirimkan paket.</p>
              </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">
                  Nama Pengirim <span className="text-rose-500">*</span>
                </label>
                {inputWithIcon(FiUser, {
                  value: form.sender_name,
                  onChange: set("sender_name"),
                  placeholder: "Nama lengkap pengirim",
                  required: true,
                })}
              </div>
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">
                  No. HP Pengirim <span className="text-rose-500">*</span>
                </label>
                {inputWithIcon(FiPhone, {
                  value: form.sender_phone,
                  onChange: set("sender_phone"),
                  placeholder: "08xxxxxxxxxx",
                  required: true,
                })}
                {form.sender_phone && !isPhoneValid(form.sender_phone) && (
                  <p className="text-[11px] font-semibold text-rose-600">
                    Format harus diawali 08, 628, atau +628 (contoh: 081234567890).
                  </p>
                )}
              </div>
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-bold text-slate-700">
                Kota Asal <span className="text-rose-500">*</span>
              </label>
              <div className="relative">
                <FiMapPin className="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-slate-400" />
                <select
                  value={form.origin_city_id}
                  onChange={(e) =>
                    setForm((prev) => ({
                      ...prev,
                      origin_city_id: e.target.value,
                      origin_district_id: "",
                      origin_village_id: "",
                      origin_postal_code: "",
                    }))
                  }
                  required
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 pl-10 pr-3 text-sm font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                >
                  <option value="">-- Pilih Kota atau Kabupaten Asal --</option>
                  {ref.cities.map((c) => (
                    <option key={c.id} value={c.id}>
                      {c.name}, Jawa Timur
                    </option>
                  ))}
                </select>
              </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              <div className="space-y-1">
                <label className="text-[11px] font-bold text-slate-700">Kecamatan Asal</label>
                <select
                  value={form.origin_district_id}
                  disabled={!form.origin_city_id}
                  onChange={(e) =>
                    setForm((prev) => ({
                      ...prev,
                      origin_district_id: e.target.value,
                      origin_village_id: "",
                      origin_postal_code: "",
                    }))
                  }
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 text-xs font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                >
                  <option value="">-- Pilih Kecamatan --</option>
                  {originDistricts.map((d) => (
                    <option key={d.id} value={d.id}>
                      {d.name}
                    </option>
                  ))}
                </select>
              </div>
              <div className="space-y-1">
                <label className="text-[11px] font-bold text-slate-700">Kelurahan atau Desa Asal</label>
                <select
                  value={form.origin_village_id}
                  disabled={!form.origin_district_id}
                  onChange={(e) => {
                    const v = originVillages.find((x) => String(x.id) === e.target.value);
                    setForm((prev) => ({
                      ...prev,
                      origin_village_id: e.target.value,
                      origin_postal_code: v?.postal_code || prev.origin_postal_code,
                    }));
                  }}
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 text-xs font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                >
                  <option value="">-- Pilih Kelurahan atau Desa --</option>
                  {originVillages.map((v) => (
                    <option key={v.id} value={v.id}>
                      {v.name} ({v.type === "KELURAHAN" ? "Kel." : "Desa"})
                    </option>
                  ))}
                </select>
              </div>
            </div>

            <div className="grid grid-cols-3 gap-2.5">
              <div>
                <label className="block text-[11px] font-bold text-slate-700 mb-1">RT</label>
                <input
                  value={form.origin_rt}
                  maxLength={3}
                  onChange={(e) => setForm({ ...form, origin_rt: e.target.value.replace(/\D/g, "") })}
                  placeholder="001"
                  className="h-9 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 font-mono text-xs"
                />
              </div>
              <div>
                <label className="block text-[11px] font-bold text-slate-700 mb-1">RW</label>
                <input
                  value={form.origin_rw}
                  maxLength={3}
                  onChange={(e) => setForm({ ...form, origin_rw: e.target.value.replace(/\D/g, "") })}
                  placeholder="002"
                  className="h-9 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 font-mono text-xs"
                />
              </div>
              <div>
                <label className="block text-[11px] font-bold text-slate-700 mb-1">Kode Pos</label>
                <input
                  value={form.origin_postal_code}
                  maxLength={5}
                  onChange={(e) => setForm({ ...form, origin_postal_code: e.target.value.replace(/\D/g, "") })}
                  placeholder="60293"
                  className="h-9 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 font-mono text-xs font-bold text-blue-700"
                />
              </div>
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-bold text-slate-700">
                Alamat Pengirim <span className="text-rose-500">*</span>
              </label>
              <div className="relative">
                <FiHome className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-slate-400" />
                <textarea
                  rows={2}
                  value={form.sender_address}
                  onChange={set("sender_address")}
                  placeholder="Jalan, nomor rumah, kecamatan, kode pos..."
                  required
                  className="w-full rounded-xl border border-slate-200 bg-slate-50/60 pl-10 pr-3 py-2.5 text-sm text-slate-800 placeholder:text-slate-400 focus:border-blue-500 focus:bg-white focus:outline-none focus:ring-2 focus:ring-blue-500/15"
                />
              </div>
            </div>
          </div>

          {/* Card 2: Informasi Penerima */}
          <div className="rounded-2xl border border-slate-200/80 bg-white p-5 sm:p-6 shadow-xs space-y-4">
            <div className="flex items-center gap-3 pb-3 border-b border-slate-100">
              <div className="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-blue-50 text-blue-600">
                <FiUsers className="h-5 w-5" />
              </div>
              <div>
                <h2 className="text-base font-extrabold text-slate-900">Informasi Penerima</h2>
                <p className="text-xs text-slate-500">Data pihak yang menerima paket.</p>
              </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">
                  Nama Penerima <span className="text-rose-500">*</span>
                </label>
                {inputWithIcon(FiUser, {
                  value: form.receiver_name,
                  onChange: set("receiver_name"),
                  placeholder: "Nama lengkap penerima",
                  required: true,
                })}
              </div>
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">
                  No. HP Penerima <span className="text-rose-500">*</span>
                </label>
                {inputWithIcon(FiPhone, {
                  value: form.receiver_phone,
                  onChange: set("receiver_phone"),
                  placeholder: "08xxxxxxxxxx",
                  required: true,
                })}
                {form.receiver_phone && !isPhoneValid(form.receiver_phone) && (
                  <p className="text-[11px] font-semibold text-rose-600">
                    Format harus diawali 08, 628, atau +628 (contoh: 081234567890).
                  </p>
                )}
              </div>
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-bold text-slate-700">
                Kota Tujuan <span className="text-rose-500">*</span>
              </label>
              <div className="relative">
                <FiMapPin className="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-slate-400" />
                <select
                  value={form.dest_city_id}
                  onChange={(e) =>
                    setForm((prev) => ({
                      ...prev,
                      dest_city_id: e.target.value,
                      dest_district_id: "",
                      dest_village_id: "",
                      dest_postal_code: "",
                    }))
                  }
                  required
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 pl-10 pr-3 text-sm font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                >
                  <option value="">-- Pilih Kota atau Kabupaten Tujuan --</option>
                  {ref.cities.map((c) => (
                    <option key={c.id} value={c.id}>
                      {c.name}, Jawa Timur
                    </option>
                  ))}
                </select>
              </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              <div className="space-y-1">
                <label className="text-[11px] font-bold text-slate-700">Kecamatan Tujuan</label>
                <select
                  value={form.dest_district_id}
                  disabled={!form.dest_city_id}
                  onChange={(e) =>
                    setForm((prev) => ({
                      ...prev,
                      dest_district_id: e.target.value,
                      dest_village_id: "",
                      dest_postal_code: "",
                    }))
                  }
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 text-xs font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                >
                  <option value="">-- Pilih Kecamatan --</option>
                  {destDistricts.map((d) => (
                    <option key={d.id} value={d.id}>
                      {d.name}
                    </option>
                  ))}
                </select>
              </div>
              <div className="space-y-1">
                <label className="text-[11px] font-bold text-slate-700">Kelurahan atau Desa Tujuan</label>
                <select
                  value={form.dest_village_id}
                  disabled={!form.dest_district_id}
                  onChange={(e) => {
                    const v = destVillages.find((x) => String(x.id) === e.target.value);
                    setForm((prev) => ({
                      ...prev,
                      dest_village_id: e.target.value,
                      dest_postal_code: v?.postal_code || prev.dest_postal_code,
                    }));
                  }}
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 text-xs font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                >
                  <option value="">-- Pilih Kelurahan atau Desa --</option>
                  {destVillages.map((v) => (
                    <option key={v.id} value={v.id}>
                      {v.name} ({v.type === "KELURAHAN" ? "Kel." : "Desa"})
                    </option>
                  ))}
                </select>
              </div>
            </div>

            <div className="grid grid-cols-3 gap-2.5">
              <div>
                <label className="block text-[11px] font-bold text-slate-700 mb-1">RT</label>
                <input
                  value={form.dest_rt}
                  maxLength={3}
                  onChange={(e) => setForm({ ...form, dest_rt: e.target.value.replace(/\D/g, "") })}
                  placeholder="001"
                  className="h-9 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 font-mono text-xs"
                />
              </div>
              <div>
                <label className="block text-[11px] font-bold text-slate-700 mb-1">RW</label>
                <input
                  value={form.dest_rw}
                  maxLength={3}
                  onChange={(e) => setForm({ ...form, dest_rw: e.target.value.replace(/\D/g, "") })}
                  placeholder="002"
                  className="h-9 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 font-mono text-xs"
                />
              </div>
              <div>
                <label className="block text-[11px] font-bold text-slate-700 mb-1">Kode Pos</label>
                <input
                  value={form.dest_postal_code}
                  maxLength={5}
                  onChange={(e) => setForm({ ...form, dest_postal_code: e.target.value.replace(/\D/g, "") })}
                  placeholder="61211"
                  className="h-9 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 font-mono text-xs font-bold text-blue-700"
                />
              </div>
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-bold text-slate-700">
                Alamat Penerima <span className="text-rose-500">*</span>
              </label>
              <div className="relative">
                <FiHome className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-slate-400" />
                <textarea
                  rows={2}
                  value={form.receiver_address}
                  onChange={set("receiver_address")}
                  placeholder="Jalan, nomor rumah, kecamatan, kode pos..."
                  required
                  className="w-full rounded-xl border border-slate-200 bg-slate-50/60 pl-10 pr-3 py-2.5 text-sm text-slate-800 placeholder:text-slate-400 focus:border-blue-500 focus:bg-white focus:outline-none focus:ring-2 focus:ring-blue-500/15"
                />
              </div>
            </div>
          </div>
        </div>

        {/* Right 5 Cols: Detail Paket, Pembayaran, Estimasi Biaya */}
        <div className="lg:col-span-5 space-y-5">
          {/* Card 3: Detail Paket */}
          <div className="rounded-2xl border border-slate-200/80 bg-white p-5 sm:p-6 shadow-xs space-y-4">
            <div className="flex items-center gap-3 pb-3 border-b border-slate-100">
              <div className="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-blue-50 text-blue-600">
                <FiBox className="h-5 w-5" />
              </div>
              <div>
                <h2 className="text-base font-extrabold text-slate-900">Detail Paket</h2>
                <p className="text-xs text-slate-500">Informasi layanan, berat, dan dimensi paket.</p>
              </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">
                  Layanan <span className="text-rose-500">*</span>
                </label>
                <div className="relative">
                  <FiTruck className="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-slate-400" />
                  <select
                    value={form.service_code}
                    onChange={set("service_code")}
                    className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 pl-10 pr-3 text-sm font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                  >
                    {(ref.services.length
                      ? ref.services
                      : [
                          { code: "REG", name: "Reguler" },
                          { code: "EXP", name: "Ekspres" },
                          { code: "SDY", name: "Sameday" },
                        ]
                    ).map((s) => (
                      <option key={s.code} value={s.code}>
                        {s.code} - {s.name}
                      </option>
                    ))}
                  </select>
                </div>
              </div>

              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">
                  Jenis Paket <span className="text-rose-500">*</span>
                </label>
                <div className="relative">
                  <FiBox className="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-slate-400" />
                  <select
                    value={form.package_type || "Umum"}
                    onChange={set("package_type")}
                    className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 pl-10 pr-3 text-sm font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                  >
                    {["Umum", "Dokumen", "Elektronik", "Pakaian", "Makanan", "Pecah Belah"].map((pt) => (
                      <option key={pt} value={pt}>
                        {pt}
                      </option>
                    ))}
                  </select>
                </div>
              </div>
            </div>

            <div className="grid grid-cols-2 gap-3">
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">
                  Berat (kg) <span className="text-rose-500">*</span>
                </label>
                {inputWithIcon(FiBox, {
                  type: "number",
                  min: "0.1",
                  step: "0.1",
                  value: form.weight_kg,
                  onChange: set("weight_kg"),
                  required: true,
                })}
              </div>
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">Nilai Barang (Rp)</label>
                {inputWithIcon(FiTag, {
                  type: "text",
                  inputMode: "numeric",
                  placeholder: "Contoh: 1.000.000",
                  value: String(form.declared_value ?? "").replace(/\D/g, "")
                    ? Number(String(form.declared_value).replace(/\D/g, "")).toLocaleString("id-ID")
                    : "",
                  onChange: (e) => {
                    const digits = e.target.value.replace(/\D/g, "");
                    setForm((prev) => ({ ...prev, declared_value: digits }));
                  },
                })}
              </div>
            </div>

            <div className="grid grid-cols-3 gap-2.5">
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">Panjang (cm)</label>
                <input
                  type="number"
                  min="0"
                  value={form.length_cm}
                  onChange={set("length_cm")}
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 text-sm text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                />
              </div>
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">Lebar (cm)</label>
                <input
                  type="number"
                  min="0"
                  value={form.width_cm}
                  onChange={set("width_cm")}
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 text-sm text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                />
              </div>
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">Tinggi (cm)</label>
                <input
                  type="number"
                  min="0"
                  value={form.height_cm}
                  onChange={set("height_cm")}
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 text-sm text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                />
              </div>
            </div>
          </div>

          {/* Card 4: Pembayaran dan Pengiriman */}
          <div className="rounded-2xl border border-slate-200/80 bg-white p-5 sm:p-6 shadow-xs space-y-4">
            <div className="flex items-center gap-3 pb-3 border-b border-slate-100">
              <div className="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-blue-50 text-blue-600">
                <FiCreditCard className="h-5 w-5" />
              </div>
              <div>
                <h2 className="text-base font-extrabold text-slate-900">Pembayaran dan Pengiriman</h2>
                <p className="text-xs text-slate-500">Metode pembayaran dan kanal pengiriman.</p>
              </div>
            </div>

            <div className="grid grid-cols-1 gap-3">
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">
                  Metode Pembayaran <span className="text-rose-500">*</span>
                </label>
                <select
                  value={
                    form.channel === "ONLINE" && form.payment_status === "PAID"
                      ? "ONLINE_QRIS"
                      : form.payment_status
                  }
                  onChange={set("payment_status")}
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 text-xs sm:text-sm font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none"
                >
                  {form.channel === "LOKET" && isAuthenticated && (
                    <option value="PAID">Lunas di Loket Gerai (Tunai)</option>
                  )}
                  <option value="ONLINE_QRIS">Bayar Online via QRIS</option>
                  <option value="ONLINE_VA">Bayar Online via Virtual Account</option>
                  <option value="COD">COD (Bayar Tunai oleh Penerima)</option>
                </select>
              </div>
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700">
                  Kanal Pengiriman <span className="text-rose-500">*</span>
                </label>
                <select
                  value={form.channel}
                  onChange={(e) => {
                    const nextCh = e.target.value;
                    setForm((prev) => ({
                      ...prev,
                      channel: nextCh,
                      payment_status:
                        nextCh === "ONLINE" && prev.payment_status === "PAID"
                          ? "ONLINE_QRIS"
                          : nextCh === "LOKET" &&
                            (prev.payment_status === "ONLINE_QRIS" ||
                              prev.payment_status === "ONLINE_VA" ||
                              prev.payment_status === "UNPAID")
                          ? "PAID"
                          : prev.payment_status,
                    }));
                  }}
                  disabled={!isAuthenticated}
                  className="h-10 w-full rounded-xl border border-slate-200 bg-slate-50/60 px-3 text-xs sm:text-sm font-semibold text-slate-800 focus:border-blue-500 focus:bg-white focus:outline-none disabled:opacity-75"
                >
                  {isAuthenticated && <option value="LOKET">Loket (Drop-off di Gerai)</option>}
                  <option value="ONLINE">Online (Penjemputan oleh Kurir)</option>
                </select>
              </div>
            </div>

            <label className="flex items-center gap-2.5 rounded-xl border border-slate-200 bg-slate-50/70 px-3.5 py-2.5 text-sm font-semibold text-slate-700 cursor-pointer">
              <input
                type="checkbox"
                checked={form.use_insurance}
                onChange={set("use_insurance")}
                className="h-4 w-4 rounded accent-blue-600"
              />
              <FiShield className="h-4 w-4 text-blue-600" />
              Sertakan asuransi barang
            </label>
            <p className="text-[11px] text-slate-500 leading-relaxed">
              Perlindungan opsional terhadap kehilangan atau kerusakan paket selama transit. Premi dihitung otomatis:
              <strong> 0,20%</strong> (REG, EXP, KRG) dan <strong>0,30%</strong> (SDY), <strong>min. Rp 2.500</strong>, maks. nilai barang <strong>Rp 50.000.000</strong> (tidak mencakup uang tunai, perhiasan, atau bahan berbahaya).
            </p>
          </div>

          {/* Card 5: Estimasi Biaya + Submit Button */}
          <div className="rounded-2xl border border-blue-200/80 bg-gradient-to-br from-[#eef5ff] to-white p-5 shadow-xs space-y-4">
            <div className="flex items-center justify-between gap-3">
              <div>
                <div className="text-sm font-extrabold text-slate-900">Estimasi Biaya</div>
                <div className="text-xs text-slate-500 mt-0.5">
                  {quote
                    ? `Berat tagih ${quote.chargeable_weight_kg} kg · ${quote.route_scope_label || "Jawa Timur"} (±${quote.estimated_distance_km || "-"} km)`
                    : "Pilih kota asal, tujuan, dan berat paket"}
                </div>
                {quote?.transport_mode_label && (
                  <div className="mt-1 inline-flex items-center gap-1.5 rounded-full bg-blue-100/80 px-2.5 py-0.5 text-[11px] font-bold text-blue-800">
                    <FiTruck className="h-3 w-3 shrink-0" />
                    <span>{quote.transport_mode_label}</span>
                  </div>
                )}
              </div>
              <div className="text-2xl sm:text-3xl font-extrabold text-blue-700 whitespace-nowrap">
                {quote ? formatRupiah(quote.total_cost) : "Rp 0"}
              </div>
            </div>

            {error && (
              <div className="rounded-xl border border-rose-200 bg-rose-50 px-3.5 py-2.5 text-xs font-semibold text-rose-700">
                {error}
              </div>
            )}

            <button
              type="submit"
              disabled={busy}
              className="inline-flex min-h-[46px] w-full items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-[#1d5bd6] to-[#0b68d9] px-5 text-sm font-extrabold text-white shadow-md shadow-blue-900/15 hover:opacity-95 transition-opacity cursor-pointer disabled:opacity-60"
            >
              <FiPrinter className="h-4 w-4" />
              {busy ? "Menyimpan Pesanan..." : "Simpan dan Terbitkan Resi"}
            </button>
          </div>

          {/* Card 6: Panduan & Ketentuan Pengiriman (Balances right column on desktop) */}
          <div className="rounded-2xl border border-slate-200/80 bg-white p-5 shadow-xs space-y-3">
            <div className="flex items-center gap-2.5 pb-2.5 border-b border-slate-100">
              <div className="grid h-8 w-8 shrink-0 place-items-center rounded-lg bg-blue-50 text-blue-600">
                <FiInfo className="h-4 w-4" />
              </div>
              <div>
                <h3 className="text-sm font-extrabold text-slate-900">Ketentuan Pengiriman</h3>
                <p className="text-[11px] text-slate-500">Ringkasan layanan dan perhitungan berat paket.</p>
              </div>
            </div>
            <ul className="space-y-2 text-xs text-slate-600 leading-relaxed">
              <li className="flex items-start gap-2">
                <span className="mt-1.5 h-1.5 w-1.5 shrink-0 rounded-full bg-blue-600" />
                <span>
                  <strong className="text-slate-800">Berat Volumetrik:</strong> Jika dimensi diisi, sistem memilih nilai terbesar antara berat aktual dan <span className="font-semibold text-slate-700">(P x L x T) / 6.000</span>.
                </span>
              </li>
              <li className="flex items-start gap-2">
                <span className="mt-1.5 h-1.5 w-1.5 shrink-0 rounded-full bg-blue-600" />
                <span>
                  <strong className="text-slate-800">Jangkauan Jawa Timur:</strong> Pickup kurir dan pengiriman mencakup 38 kabupaten/kota serta 54 titik hub aktif.
                </span>
              </li>
              <li className="flex items-start gap-2">
                <span className="mt-1.5 h-1.5 w-1.5 shrink-0 rounded-full bg-blue-600" />
                <span>
                  <strong className="text-slate-800">Asuransi Barang:</strong> Melindungi paket bernilai tinggi dari risiko kehilangan atau kerusakan selama transit.
                </span>
              </li>
            </ul>
          </div>
        </div>
      </form>

      {/* Bottom Info Notice */}
      <div className="flex items-center gap-2.5 rounded-xl border border-blue-100 bg-blue-50/70 px-4 py-3 text-xs font-semibold text-blue-800">
        <FiInfo className="h-4 w-4 shrink-0 text-blue-600" />
        Biaya pengiriman dan nomor resi akan dihitung serta diterbitkan secara otomatis oleh sistem berdasarkan data yang Anda masukkan.
      </div>
    </motion.div>
  );
}
