import React from "react";
import { Swiper, SwiperSlide } from "swiper/react";
import { Autoplay, Pagination } from "swiper/modules";
import "swiper/css";
import "swiper/css/pagination";
import { useAppStore } from "@/store/useAppStore";

const ITEMS = [
  {
    src: "/images/banner-reguler.webp",
    srcMobile: "/images/banner-reguler-1200.webp",
    alt: "Layanan Reguler - Jangkauan 38 Kabupaten dan Kota Jawa Timur",
  },
  {
    src: "/images/banner-ekspres.webp",
    srcMobile: "/images/banner-ekspres-1200.webp",
    alt: "Layanan Ekspres dan Sameday - Pengiriman Cepat dan Terukur Tepat Waktu",
  },
  {
    src: "/images/banner-bukti-foto.webp",
    srcMobile: "/images/banner-bukti-foto-1200.webp",
    alt: "Bukti Foto dan Privasi - Dokumentasi Serah Terima yang Aman dan Terjaga",
  },
];

export function ResponsiveSlider() {
  const setActiveSlide = useAppStore((s) => s.setActiveSlide);

  return (
    <div className="w-full overflow-hidden rounded-2xl shadow-md border border-slate-200/70 bg-slate-900">
      <Swiper
        modules={[Autoplay, Pagination]}
        spaceBetween={0}
        slidesPerView={1}
        grabCursor
        touchEventsTarget="container"
        autoplay={{ delay: 4500, disableOnInteraction: false }}
        pagination={{ clickable: true }}
        onSlideChange={(swiper) => setActiveSlide(swiper.activeIndex)}
        className="w-full"
      >
        {ITEMS.map((slide, idx) => (
          <SwiperSlide key={idx}>
            <picture className="block w-full">
              <source media="(max-width: 768px)" srcSet={slide.srcMobile} />
              <img
                src={slide.src}
                alt={slide.alt}
                loading={idx === 0 ? "eager" : "lazy"}
                className="block w-full h-auto object-contain select-none"
              />
            </picture>
          </SwiperSlide>
        ))}
      </Swiper>
    </div>
  );
}
