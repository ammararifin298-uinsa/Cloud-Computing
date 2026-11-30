# LacakIn (`logistik-dr`) — Sistem Logistik dan Pelacakan Paket High Availability

> **Tugas Terstruktur Cloud Computing — Kelompok 6**  
> **Dosen Pengampu:** Dr. Moch Yasin, S.Kom., M.Kom., M.B.A., MTCNA., CDCP  
> **Studi Kasus:** Dashboard Logistik dan Rantai Pasok (*Supply Chain*) Wilayah Jawa Timur (38 Kabupaten/Kota, 38 Hub)

**LacakIn v2.5.0** adalah aplikasi manajemen pesanan, kalkulator tarif, pelacakan resi *real-time*, dan pencatatan checkpoint pengiriman berbasis arsitektur **Microservices**, **High Availability (HA)**, **Full-Stack Horizontal Auto-Scaling**, **Redis Volatile RAM Cache & Stateless Session**, **Edge WAF + Honeypot**, **Real Edge CDN Proxy Cache**, dan **Disaster Recovery (DR)** di atas Docker (`19` kontainer seragam `lacakin-*`).

---

## 1. Tim Pengembang (Kelompok 6)

| Nama | NIM | Peran Utama |
| :--- | :--- | :--- |
| **Ammar Arifin** | 09040624081 | Lead Architect, Backend Microservices Express.js, dan Koordinator DRP |
| **Azzam Wildan Shidqii Al-afghani** | 09040623054 | Database Architect (PostgreSQL Primary/Replica, PgBouncer, HAProxy) dan Backup Lead |
| **Hassan Abdirahman Saman** | 09060624104 | Frontend React + TypeScript + Tailwind CSS v4 + Mobile-First UI/UX |
| **Moch. Rafli** | 09020624038 | Containerization, Nginx Load Balancer, WAF/Honeypot, Rate Limiting, MinIO, dan Edge CDN |
| **Muhammad Yusuf Multazam** | 09020624053 | Quality Assurance, Load Testing (`k6`), DR Testing, dan Dokumentasi |

---

## 2. Arsitektur Sistem (LacakIn v2.5.0)

```mermaid
flowchart TB
    Client["Pengguna Publik (/lacak, /tarif) dan Pegawai (Browser / Mobile)"]
    Client -->|"HTTP :8000 (Utama)"| LB1["Nginx Load Balancer 1 (lacakin-lb-1)\nWAF + Honeypot + Rate Limit 429 + Micro-Cache"]
    Client -.->|"HTTP :8001 (Standby Failover)"| LB2["Nginx Load Balancer 2 (lacakin-lb-2)\nFailover Gateway + WAF + Honeypot"]

    subgraph FrontendAndCDN["Static & Edge CDN Tier"]
        CDN["Edge CDN (lacakin-cdn :8080)\nReact SPA (/assets, /images 7d) + proxy_cache /uploads (MISS/HIT)"]
        MinIO[("MinIO Object Storage (lacakin-minio :9000/:9001)\nKhusus Foto Bukti, Avatar & Dokumen (lacakin-media)")]
    end

    subgraph Microservices["Stateless Express.js Microservices Tier (Autoscale 2..10 Node)"]
        MS1["lacakin-tracking-service-1..2\nOrders, Tariffs, Tracking, Dashboard"]
        MS2["lacakin-auth-service-1..2\nJWT Auth, RBAC, Users, Settings, Backups"]
        MS3["lacakin-media-service-1..2\nMultipart Upload & Magic-Bytes Validation"]
    end

    subgraph CacheTier["Volatile RAM Cache & Stateless Session Tier"]
        Redis[("Redis 7 Alpine (lacakin-redis :6379)\nRAM-only 64MB LRU (Fail-Open)\nRef Data Cache + Session Verify (Non-Financial)")]
    end

    subgraph DataTier["Database, Connection Pooling & DR Tier"]
        PGBRW["PgBouncer RW (lacakin-pgbouncer-rw :6432)\nTransaction Pool (25 conn)"]
        PGBRO["PgBouncer RO (lacakin-pgbouncer-ro :6432)\nTransaction Pool (25 conn)"]
        HAP["HAProxy Read Balancer (lacakin-haproxy-db :5432)\nL4 leastconn + Active Healthcheck"]
        DBP[("PostgreSQL 16 Primary (lacakin-db-primary)\nWrite / ACID (256 MB)")]
        DBR[("PostgreSQL 16 Read Replicas (lacakin-db-replica-1..2)\nScalable 2..20 Node (256 MB/DB)")]
        BKP["DR Backup Worker (lacakin-backup)\npg_dump 15m dari Replica + SHA-256\n./backups (24h) + rclone GDrive (2-30d)"]
    end

    AH["Auto-Healing Watchdog (lacakin-autoheal)"]

    LB1 --> CDN
    LB2 --> CDN
    CDN -->|"proxy_cache (MISS -> HIT)"| MinIO

    LB1 --> MS1 & MS2 & MS3
    LB2 --> MS1 & MS2 & MS3
    MS1 & MS2 <--> Redis
    MS3 --> MinIO
    MS2 --> MinIO

    MS1 & MS2 & MS3 -->|"Write (POST/PATCH/DELETE)"| PGBRW --> DBP
    MS1 & MS2 & MS3 -->|"Read (GET)"| PGBRO --> HAP --> DBR
    DBP -->|"WAL Streaming Replication"| DBR
    HAP -.->|"Offload Dump (Zero Primary Load)"| BKP
```

### Sorotan Arsitektur & Keamanan
- **19 Kontainer Seragam `lacakin-*`:** Nama project dikunci ke `lacakin` di [docker-compose.yml](docker-compose.yml) (dengan volume database & MinIO terikat aman) sehingga seluruh replika dan layanan tampil rapi (`lacakin-lb-1..2`, `lacakin-auth-service-1..2`, `lacakin-tracking-service-1..2`, `lacakin-media-service-1..2`, `lacakin-redis`, `lacakin-db-primary`, `lacakin-db-replica-1..2`, `lacakin-pgbouncer-rw/ro`, `lacakin-haproxy-db`, `lacakin-minio`, `lacakin-cdn`, `lacakin-backup`, `lacakin-autoheal`).
- **Redis Volatile RAM Cache & Stateless Session (`lacakin-redis`):**
  - Berjalan *RAM-only* (`--save "" --appendonly no --maxmemory 64mb --maxmemory-policy allkeys-lru`) dengan *zero-dependency* client (`backend/src/infra/redis.js`) yang **fail-open** (jika Redis dimatikan, aplikasi otomatis *fallback* ke PostgreSQL tanpa error).
  - Menyimpan cache data referensi *read-heavy* (`lacakin:ref:v1`, TTL 120 detik) dan verifikasi sesi lintas replika (`lacakin:sess:<uid>`, TTL 180 detik, *evict* instan saat logout/perubahan role). **Tidak pernah digunakan untuk transaksi finansial/order** (tetap 100% ACID ke PostgreSQL).
- **WAF (*Web Application Firewall*) & Honeypot di Edge Nginx (`nginx/nginx.conf`):**
  - **WAF:** Memblokir SQL Injection (`union select`, `information_schema`, `sleep(`), XSS (`<script`, `javascript:`), *path traversal* (`../`, `/etc/passwd`), serta *User-Agent* scanner (`sqlmap`, `nikto`, `gobuster`, `wpscan`, dll.) dengan `HTTP 403 Forbidden` sebelum menyentuh backend.
  - **Honeypot:** Jalur umpan (`/wp-admin`, `/wp-login.php`, `/phpmyadmin`, `/.env`, `/.git`, `/shell.php`, dll.) dijebak dengan header `X-Honeypot: trapped` + `X-WAF-Action: HONEYPOT` dan dicatat dalam format JSON terpisah ke `/var/log/nginx/honeypot.log`.
- **3 Stateless Express.js Microservices:** `tracking-service`, `auth-service`, dan `media-service` berjalan non-root (`appuser`), `read_only: true`, `cap_drop: [ALL]`, minimal 2 replika aktif (*Zero-Downtime Failover*) dan otomatis *scale-out* hingga 10 node.
- **Database High Availability & Read Scaling:** `PgBouncer` (RW & RO, 25 koneksi aktif/DB) + `HAProxy` Layer-4 Read Balancer + PostgreSQL 16 `db-primary` + `db-replica` (*scalable* 2–20+ node).
- **Pemisahan Storage, CDN, dan Backup:**
  - **MinIO (`lacakin-minio`):** Khusus menyimpan media aplikasi (foto bukti pengiriman, avatar, dan dokumen pegawai/kurir — `536` objek aktif terverifikasi 100%).
  - **Edge CDN (`lacakin-cdn`):** Menyajikan aset statis React (`/assets/*` & `/images/*`, `X-CDN-Cache: HIT-EDGE-STATIC`, cache 7 hari) dan menerapkan **Nginx `proxy_cache` nyata** di depan MinIO untuk `/uploads/*` dengan header asli `X-Cache-Status: MISS` → `HIT`.
  - **DR Backup (`lacakin-backup`):** Menarik `pg_dump -Fc -Z 6` tiap 15 menit dari **Read Replica**, diverifikasi `pg_restore --list` + `SHA-256`, retensi lokal 24 jam di `./backups` + siap sinkronisasi off-site 2–30 hari via `rclone` ke Google Drive.
- **Logika Bisnis & Kepatuhan:**
  - Kalkulator tarif Jawa Timur 38 kabupaten/kota (`REG`, `EXP`, `KRG`, `SDY` Rp 200/km maks. 45 km & cutoff 15:00 WIB, pemblokiran `EXP`/`SDY` ke wilayah kepulauan Bawean & Sumenep, asuransi 0,20%–0,30% min. Rp 2.500, batas COD Rp 2 juta).
  - *Hybrid State Machine* (`BOOKED` → `DIPICKUP` → `DITERIMA` → `DISIMPAN` → `DALAM_PERJALANAN` → `DIKIRIM` → `SELESAI`, jalur cepat Same Day `DIPICKUP` → `DIKIRIM`, fitur Tolak Pickup kurir, kuota beban kurir 15 Motor / 30 Van, dan masking PII otomatis > 30 hari sesuai UU PDP).
  - Registrasi kurir 5 tahap dengan validasi NIK 16 digit, syarat usia minimal 21 tahun, 22 bank Indonesia, dan unggah dokumen lengkap termasuk foto buku tabungan.

---

## 3. Tech Stack

- **Backend (`backend/`):** Node.js 22 (ESM), Express.js, `pg` (PgBouncer-safe R/W split), native RESP2 Redis client, Zod, Helmet, `@aws-sdk/client-s3` (MinIO), Clean Architecture OOP (Hybrid State Machine, Strategy Pattern Tariff Calculator, WIB Luhn Check-Digit Resi Generator `LCK-{LAYANAN}-YYMMDD-NNNNNC`, Observer Audit Bus, Idempotency Key).
- **Frontend (`frontend/`):** React 19, TypeScript, Vite 6, Tailwind CSS v4, Shadcn UI (`button`, `input`, `card`, `label`, `sheet`, `sonner`), React Icons, Motion (`motion/react`), Zod, React Hook Form, Axios, Zustand, Swiper.js, MapLibre GL + Leaflet (Peta Hub Jawa Timur), Auto-Scan Barcode (`BarcodeDetector` + `@zxing/browser`), Auto-Generate Barcode Code128 (`jsbarcode`) + Cetak Resi Thermal, Unduh Kartu Pegawai (PNG), Laporan Rekapitulasi per Role (`/laporan`), serta Ekspor CSV & Cetak PDF A4.
- **Database (`db/`):** PostgreSQL 16 dengan skema wilayah Jawa Timur lengkap (`01-init.sql` s.d. `23-sync-seed-alignment.sql` + `seed.sql`), mencakup **38 Kabupaten/Kota**, **38 Hub**, **79 paket** terverifikasi, **284 foto bukti** di MinIO, serta **34 akun** pegawai dan calon kurir lengkap.

---

## 4. Struktur Direktori

```text
logistik-dr/
├── backend/              # 3 Microservices Express.js + Redis Client + Seed Media + Unit Tests (6/6)
├── frontend/             # Aplikasi SPA React 19 + TypeScript + Tailwind v4 + Shadcn UI
├── db/                   # Migrasi & seed PostgreSQL 16 (01-init.sql s.d. 23-sync-seed-alignment.sql)
├── nginx/                # nginx.conf (2 LB + WAF + Honeypot + Rate Limit) & cdn.conf (Edge proxy_cache)
├── pgbouncer/            # Konfigurasi PgBouncer RW & RO (Transaction Pooling)
├── haproxy/              # haproxy.cfg (L4 Read Balancer 1..30 db-replica)
├── minio/                # Dockerfile MinIO Object Storage (khusus media)
├── backup/               # backup.sh, restore.sh, & dr-test.ps1 (Skenario Kelompok 6)
├── loadtest/             # autoscaler.ps1 (App 2..10 & DB 2..20), stress.js, auth-stress.js, cdn-stress.js
├── docs/                 # Laporan Final, Laporan P1–P5, Audit, & Diagram Arsitektur
├── pdf-docs/             # Versi PDF Laporan P1–P5 & DRP Kelompok 6
├── SECURITY.md           # Kebijakan Keamanan & Threat Model (STRIDE)
├── docker-compose.yml    # Orkestrasi penuh 19 container lacakin-* (HA, Redis, WAF, CDN, DR)
└── run.ps1               # Menu kontrol interaktif PowerShell
```

---

## 5. Cara Menjalankan

### A. Menyalakan Seluruh Sistem
```powershell
# 1. Salin konfigurasi environment (opsional jika ingin kustomisasi)
Copy-Item .env.example .env

# 2. Build frontend & jalankan seluruh 19 container lacakin-*
npm --prefix frontend run build
docker compose up -d --build

# 3. Cek seluruh container berstatus Up (healthy)
docker compose ps
```
*(Atau gunakan menu interaktif: `.\run.ps1`)*

### B. Akses Layanan
- **Aplikasi Utama (LB 1 + WAF/Honeypot):** http://localhost:8000 (`/lacak`, `/tarif`, `/login`, `/register`)
- **Standby Load Balancer (LB 2):** http://localhost:8001
- **Edge CDN Langsung:** http://localhost:8080/cdn-health
- **MinIO Console (Media Storage):** http://localhost:9001 (`lacakin_minio` / `lacakin_minio_secret_2026`)

### C. Akun Pegawai Default (`APP_ENV=dev`)
| Role | Username / Kode | Kata Sandi |
| :--- | :--- | :--- |
| **Superadmin** | `superadmin` / `SUP-0001` | `super123` |
| **Admin** | `admin` / `ADM-0001` | `admin123` |
| **Operator** | `operator` / `OPR-0001` | `op123` |
| **Supervisor** | `supervisor` / `SPV-0001` | `spv123` |
| **Kurir** | `kurir` / `KUR-0001` | `kurir123` |

---

## 6. Pengujian & Verifikasi (Unit Test, Redis, WAF/Honeypot, CDN, `k6`, & DR)

```powershell
# 1. Unit Test Backend (6/6: State Machine, Anti-IDOR, Tariff Calculator, WIB Luhn Resi, Security, Boundary Audit)
npm --prefix backend test

# 2. Verifikasi Redis Volatile RAM Cache
curl.exe -s http://localhost:8000/api/reference > $null
docker exec lacakin-redis redis-cli KEYS "lacakin:*"

# 3. Verifikasi Edge WAF (SQLi & Scanner -> 403 Forbidden)
curl.exe -i "http://localhost:8000/api/reference?q=1+union+select+1"
curl.exe -i -A "sqlmap/1.7" "http://localhost:8000/api/reference"

# 4. Verifikasi Honeypot (403 + X-Honeypot: trapped + JSON log)
curl.exe -i "http://localhost:8000/wp-admin"
docker exec lacakin-lb-1 tail -n 3 /var/log/nginx/honeypot.log

# 5. Verifikasi Edge CDN Static (/images/*) & MinIO Proxy Cache (/uploads/* MISS -> HIT)
curl.exe -I "http://localhost:8000/images/hero-delivery-van.webp"

# 6. Full-Stack Autoscaler & Stress Test k6
.\loadtest\autoscaler.ps1
.\loadtest\run-test.ps1 -Name tracking-stress -Script stress.js -Hold 10s -Ramp 5s
.\loadtest\run-test.ps1 -Name auth-stress     -Script auth-stress.js -Hold 10s -Ramp 5s
.\loadtest\run-test.ps1 -Name cdn-after       -Script cdn-stress.js -Hold 10s -Ramp 5s

# 7. Uji Disaster Recovery Otomatis (Skenario Wajib Kelompok 6)
.\backup\dr-test.ps1
```

### Ringkasan Hasil Verifikasi DR, HA, & Keamanan Terukur
| Skenario Uji | Hasil Terukur | Target DRP / SLA | Status |
| :--- | :--- | :--- | :---: |
| **Wajib Kelompok 6 (D2):** Matikan paksa `db-primary` → Restore `/restore.sh` → Sukses `POST /api/events` baru | **RTO = `22,68 detik`** | $\le 15$ menit | **Lulus** |
| **Human Error (D4):** Hapus data tracking → Restore snapshot dari Read Replica | **RTO = `1,46 detik`** | $\le 15$ menit | **Lulus** |
| **Microservice Failover (D1):** Matikan paksa 1 node `tracking-service` | **`342 ms`** (*Zero Downtime*) | $< 5$ detik | **Lulus** |
| **Load Balancer Failover (D6):** Matikan `lb-1` (`:8000`) → alih ke `lb-2` (`:8001`) | **`14 ms`** | $< 5$ detik | **Lulus** |
| **Real Edge CDN Cache → MinIO:** Akses `/uploads/*` via `lacakin-cdn` | **`X-Cache-Status: MISS` → `HIT`** (`536/536` media aktif) | Real Cache | **Lulus** |
| **Redis Volatile Cache & Fail-Open:** Cache `/api/reference` & sesi, fallback otomatis jika Redis stop | **`lacakin:ref:v1` + `lacakin:sess:*` aktif**, tetap `200 OK` saat Redis mati | HA Fail-Open | **Lulus** |
| **Edge WAF & Honeypot:** Uji SQLi, scanner `sqlmap`, dan jalur umpan `/wp-admin` | **`403 Forbidden`** + `X-Honeypot: trapped` + JSON `honeypot.log` | Edge Block | **Lulus** |
