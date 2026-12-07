# LacakIn (`logistik-dr`) — Sistem Logistik High Availability, Auto-Sharding, Multi-Edge CDN, & DR 2-Server

> **Tugas Terstruktur Cloud Computing — Kelompok 6**  
> **Dosen Pengampu:** Dr. Moch Yasin, S.Kom., M.Kom., M.B.A., MTCNA., CDCP  
> **Studi Kasus:** Dashboard Logistik dan Rantai Pasok (*Supply Chain*) Wilayah Jawa Timur (38 Kabupaten/Kota, 38 Hub)

**LacakIn v2.6.0** adalah sistem logistik end-to-end berbasis **Microservices**, **Multi-Server Stateless Login (Redis)**, **Horizontal Auto-Scaling**, **Multi-Edge CDN di depan MinIO S3 Object Storage**, **Sharding Database Otomatis (PostgreSQL 16 `HASH` + `postgres_fdw`)**, **Edge WAF + Honeypot**, dan **Synchronous Failover 2 Laptop Tanpa Kehilangan Data (`RPO = 0`)**.

---

## 1. Tim Pengembang (Kelompok 6)

| Nama | NIM | Peran Utama |
| :--- | :--- | :--- |
| **Ammar Arifin** | 09040624081 | Lead Architect, Backend Microservices Express.js, dan Koordinator DRP |
| **Azzam Wildan Shidqii Al-afghani** | 09040623054 | Database Architect (PostgreSQL Sharding, Sync Replication, PgBouncer, HAProxy) & Backup Lead |
| **Hassan Abdirahman Saman** | 09060624104 | Frontend React 19 + TypeScript + Tailwind CSS v4 + Blueprint UI `/arsitektur` |
| **Moch. Rafli** | 09020624038 | Containerization, Nginx Load Balancer, WAF/Honeypot, Multi-Edge CDN, dan MinIO S3 |
| **Muhammad Yusuf Multazam** | 09020624053 | Quality Assurance, Autoscaling & Load Testing (`k6`), Failover 2-Laptop, dan Dokumentasi |

---

## 2. Kesesuaian Desain vs Implementasi (5 Pilar Utama Cloud Computing)

Halaman interaktif **Desain Bersebelahan dengan Implementasi Live** dapat dibuka langsung di **`http://localhost:8000/arsitektur`** (dan versi cetak A3 di [`docs/arsitektur-final-onpremise-lacakin.html`](docs/arsitektur-final-onpremise-lacakin.html)).

| No | Pilar Cloud Computing | Desain Arsitektur | Implementasi Nyata & Pembuktian Live |
| :-: | :--- | :--- | :--- |
| **1** | **Login Multi-Server** | Stateless Auth Worker (`2→10`) + Sesi terpusat di **Redis Primary/Replica** | `lacakin-auth-service-1..2` berbagi sesi `lacakin:sess:<uid>` di `lacakin-redis`; header `X-App-Node` membuktikan sesi tetap hidup meski salah satu node dimatikan. |
| **2** | **Auto-Scale** | Scale-out otomatis App (`2→10`), CDN (`2→6`), & Read DB (`2→20`) berbasis beban CPU | [`loadtest/autoscaler.ps1`](loadtest/autoscaler.ps1) memantau `docker stats` tiap 5 detik (`CPU > 65%` scale-up, `< 20%` scale-down); Nginx & HAProxy menemukan replika baru tanpa restart. |
| **3** | **CDN Distribution + Object Storage** | Multi-Edge Nginx Cache (`2→6` PoP) menarik seluruh gambar dari **MinIO S3** | `lacakin-cdn-1` & `lacakin-cdn-2` menyajikan `/uploads/*` (536 foto bukti/dokumen) **dan** `/images/*` (21 gambar UI/banner) langsung dari bucket `lacakin-media` di `lacakin-minio` (`X-Origin-Storage: minio-s3`, `X-CDN-Edge`, `X-Cache-Status: MISS → HIT`). |
| **4** | **Sharding Database Otomatis** | Partisi horizontal otomatis berdasarkan `hash(kode_resi)` ke beberapa node DB fisik | PostgreSQL 16 Declarative `PARTITION BY HASH(code)` + `postgres_fdw` ([`db/24-auto-hash-sharding.sql`](db/24-auto-hash-sharding.sql)) secara otomatis memecah resi & event ke kontainer fisik `lacakin-db-shard-1` (`REM 0`) dan `lacakin-db-shard-2` (`REM 1`). |
| **5** | **Failover 2 Laptop Tanpa Kehilangan Data (`RPO = 0`)** | Server 1 (Aktif) ↔ Kabel LAN Sync WAL + Redis Replica + MinIO Mirror ↔ Server 2 (Siaga + Watchdog 5s) | `synchronous_commit = on` + `synchronous_standby_names = 'ANY 1 (*)'` menjamin **RPO = 0 byte**; [`docker-compose.laptop-a.yml`](docker-compose.laptop-a.yml), [`docker-compose.laptop-b.yml`](docker-compose.laptop-b.yml), dan [`failover/watchdog-server2.sh`](failover/watchdog-server2.sh) otomatis mem-promote DB, Shard 1–2, & Redis saat Laptop 1 mati. |

---

## 3. Diagram Arsitektur 2-Server (On-Premise HA, Sharding, & DR)

```mermaid
flowchart TB
    Client["Pengguna · Browser (Publik & Pegawai 5 Role)"]
    VIP["Titik Masuk Tunggal · DNS lacakin.lokal (:8000 Utama / :8001 Failover)\nMenunjuk ke Server 1 (Aktif) · Otomatis beralih ke Server 2 saat Server 1 mati"]
    Client --> VIP

    subgraph S1["SERVER 1 · UTAMA (Laptop 1 — Aktif · 21 Kontainer Dasar · Maks 8,25 vCPU / 3,45 GB RAM)"]
        LB1["WAF + Honeypot + Load Balancer\nlacakin-lb-1 & lb-2 (2x 0,5c · 128M)"]
        CDN1["Multi-Edge CDN + React SPA\nlacakin-cdn-1..6 (0,5c · 192M/node)"]
        S3_1[("MinIO S3 Origin\nlacakin-minio (0,5c · 256M)\n557 gambar /uploads & /images")]
        AUTH1["Login Server Stateless\nauth-service 1..10 (0,5c · 256M)"]
        RED1[("Redis PRIMARY\nlacakin-redis (0,25c · 96M)\nSesi + Cache Referensi")]
        APP1["Backend Microservices\ntracking 1..10 & media 1..10"]
        POOL1["PgBouncer RW/RO + HAProxy\n+ PostgreSQL HASH(code) Shard Router"]
        DBP1[("DB Coordinator Primary\n+ 2..20 Read Replicas")]
        SH1_A[("Shard 1 Primary\nlacakin-db-shard-1 (0,4c · 160M)")]
        SH2_A[("Shard 2 Primary\nlacakin-db-shard-2 (0,4c · 160M)")]
        BKP1["Backup Worker (pg_dump tiap shard)\nLokal 24j + rclone GDrive 30h"]

        LB1 --> CDN1 -->|"proxy_cache MISS->HIT"| S3_1
        LB1 --> AUTH1 & APP1
        AUTH1 & APP1 <--> RED1
        APP1 --> POOL1
        POOL1 --> DBP1 & SH1_A & SH2_A
        DBP1 & SH1_A & SH2_A -.-> BKP1
    end

    subgraph S2["SERVER 2 · CADANGAN (Laptop 2 — Hot Standby · Salinan Lengkap Server 1)"]
        LB2_S["WAF + Honeypot + LB Siaga"]
        CDN2["Multi-Edge CDN + MinIO Replica"]
        RED2[("Redis REPLICA\nREPLICAOF Server 1")]
        DBP2[("DB Coord + Shard 1..2 REPLICA\nSync Streaming WAL (RPO = 0)")]
        WD2["Watchdog Failover (0,25c · 64M)\nCek Server 1 tiap 5 detik -> Auto-Promote"]
    end

    VIP --> LB1
    VIP -.->|"Failover saat Server 1 mati"| LB2_S
    RED1 -.->|"LAN: Replikasi Sesi Redis"| RED2
    DBP1 & SH1_A & SH2_A -.->|"LAN: Sync WAL (RPO = 0)"| DBP2
    S3_1 -.->|"LAN: Mirror Media"| CDN2
    WD2 -.->|"Ping 5s -> pg_promote + REPLICAOF NO ONE"| DBP2 & RED2
```

---

## 4. Cara Menjalankan & Menguji 5 Pilar

### A. Menyalakan Sistem (1 Laptop / Mode Standar)
```powershell
Copy-Item .env.example .env
npm --prefix frontend run build
docker compose up -d --build
docker compose ps
```
Buka **`http://localhost:8000/arsitektur`** untuk melihat **Desain Bersebelahan dengan Implementasi Live** dan tombol uji otomatis ke-5 pilar.

### B. Menjalankan Mode Failover 2 Laptop Tanpa Kehilangan Data (`RPO = 0`)
1. **Di Laptop 1 (Server Utama Aktif):**
   ```powershell
   docker compose -f docker-compose.yml -f docker-compose.laptop-a.yml up -d
   ```
2. **Di Laptop 2 (Server Cadangan Siaga + Watchdog 5 Detik):**
   ```powershell
   $env:SERVER_1_IP="192.168.1.10"   # Ganti dengan IP LAN/Wi-Fi Laptop 1
   docker compose -f docker-compose.yml -f docker-compose.laptop-b.yml up -d
   ```
3. **Uji Cabut / Matikan Laptop 1:** Dalam ≤ 10 detik, `lacakin-srv2-08-watchdog-failover-1` di Laptop 2 otomatis mem-promote `db-primary`, `db-shard-1`, `db-shard-2` (`pg_promote`) dan `redis` (`REPLICAOF NO ONE`) dengan **0 baris data hilang** dan **tanpa perlu login ulang**.

### C. Menghubungkan Backup Otomatis ke Google Drive (`rclone`)
```powershell
.\backup\setup-gdrive.ps1
```
*(Membuka OAuth Google Drive di browser, menyimpan token secara lokal di `backup/rclone.conf` yang sudah masuk `.gitignore`, lalu menyinkronkan `.dump` Primary + tiap Shard ke folder `LacakIn-Backups` dengan retensi 30 hari).*

### D. Perintah Verifikasi Cepat via Terminal (PowerShell)
```powershell
# 1. Unit Test Backend (6/6)
npm --prefix backend test

# 2. Bukti Multi-Edge CDN + Origin MinIO S3 (/images/* & /uploads/*)
1..4 | ForEach-Object { curl.exe -s -I "http://localhost:8000/images/hero-delivery-van.webp" | Select-String "X-Origin-Storage|X-CDN-Edge|X-Cache-Status" }

# 3. Bukti Sharding Database Otomatis (Shard 1 vs Shard 2)
docker exec lacakin-srv1-07-db-shard-1 psql -U logistik -d logistik_shard -c "SELECT 'shard-1' AS node, count(*) AS shipments FROM shipments_shard_data;"
docker exec lacakin-srv1-07-db-shard-2 psql -U logistik -d logistik_shard -c "SELECT 'shard-2' AS node, count(*) AS shipments FROM shipments_shard_data;"

# 4. Bukti Replikasi Sinkron RPO = 0 (sync_state = quorum/sync, sent_lsn == flush_lsn)
docker exec lacakin-srv1-07-db-primary-1 psql -U logistik -d logistik -c "SELECT application_name, state, sync_state, sent_lsn, flush_lsn FROM pg_stat_replication;"

# 5. Bukti WAF & Honeypot
curl.exe -i "http://localhost:8000/api/reference?q=1+union+select+1"
curl.exe -i "http://localhost:8000/wp-admin"
```

---

## 5. Akun Pegawai Default (`APP_ENV=dev`)
| Role | Username / Kode | Kata Sandi |
| :--- | :--- | :--- |
| **Superadmin** | `superadmin` / `SUP-0001` | `super123` |
| **Admin** | `admin` / `ADM-0001` | `admin123` |
| **Operator** | `operator` / `OPR-0001` | `op123` |
| **Supervisor** | `supervisor` / `SPV-0001` | `spv123` |
| **Kurir** | `kurir` / `KUR-0001` | `kurir123` |
