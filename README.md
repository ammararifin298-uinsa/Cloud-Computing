# LacakIn (`logistik-dr`) - Sistem Logistik High Availability, Auto-Sharding, Multi-Edge CDN, dan DR 2-Server

> **Ujian Akhir Semester Cloud Computing - Kelompok 6 (UIN Sunan Ampel Surabaya)**  
> **Dosen Pengampu:** Dr. Moch Yasin, S.Kom., M.Kom., M.B.A., MTCNA., CDCP  
> **Studi Kasus:** Sistem Manajemen Logistik dan Pelacakan Paket Wilayah Jawa Timur (38 Kabupaten/Kota, 666 Kecamatan, 54 Gerai dan Hub)  
> **Video Demo UAS:** [YouTube - Demonstrasi 5 Skenario UAS LacakIn](https://www.youtube.com/watch?v=kU90xqx5ND0) | **Laporan Final:** [PDF](docs/pdf/Laporan_Final_UAS_LacakIn_Kelompok_6.pdf) · [DOCX](docs/docx/Laporan_Final_UAS_LacakIn_Kelompok_6.docx) · [Panduan Testing UAS](docs/markdown/PANDUAN_TESTING_UAS.md)

**LacakIn** adalah platform logistik end-to-end berbasis **Microservices**, **Multi-Server Stateless Login (Redis)**, **Horizontal Auto-Scaling**, **Multi-Edge CDN di depan MinIO S3 Object Storage**, **Dynamic Hash Sharding Database Otomatis (PostgreSQL 16 `HASH` + `postgres_fdw`)**, **Edge WAF + Honeypot + Anti-Enumeration**, dan **Synchronous Failover 2 Perangkat Tanpa Kehilangan Data (`RPO = 0`, `RTO <= 10 detik`)**.

![Tampilan Dashboard Utama Superadmin LacakIn](docs/diagrams/screenshots/web-dashboard.png)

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

Halaman interaktif **Desain Bersebelahan dengan Implementasi Live** dapat dibuka langsung di **`http://localhost:8000/arsitektur`**, dan Laporan Final lengkap tersedia di [`docs/pdf/Laporan_Final_UAS_LacakIn_Kelompok_6.pdf`](docs/pdf/Laporan_Final_UAS_LacakIn_Kelompok_6.pdf) serta [`docs/docx/Laporan_Final_UAS_LacakIn_Kelompok_6.docx`](docs/docx/Laporan_Final_UAS_LacakIn_Kelompok_6.docx).

| No | Pilar Cloud Computing | Desain Arsitektur | Implementasi Nyata & Pembuktian Live |
| :-: | :--- | :--- | :--- |
| **1** | **Login Multi-Server (Stateless)** | Stateless Auth Worker (`2→10`) + Sesi terpusat di **Redis Primary/Replica** | `lacakin-srv1-04-auth-1..5` berbagi sesi `lacakin:sess:<uid>` di `05-redis-1`; mematikan worker 1-2 lalu menyalakan worker 4-5 tetap login (`HTTP 200 OK`, zero-logout). |
| **2** | **Auto-Scale Horizontal** | Scale-out otomatis App (`2→10`), CDN (`2→6`), dan Read DB (`2→20`) berbasis beban CPU | [`loadtest/autoscaler.ps1`](loadtest/autoscaler.ps1) memantau `docker stats` tiap 5 detik (otomatis `scale_up` saat beban k6 tinggi dan `scale_down` saat beban turun); Nginx dan HAProxy menemukan replika baru tanpa restart. |
| **3** | **CDN Distribution + Object Storage** | Multi-Edge Nginx Cache (`2→6` PoP) menarik 100% gambar dari **MinIO S3** | `03-cdn-1` dan `03-cdn-2` menyajikan 100% media dari bucket `lacakin-media` di `05-minio-1` (22 gambar statis termasuk `/logo.svg` dan 332 bukti foto `/uploads/*`) dengan header `X-Origin-Storage: minio-s3`, `X-CDN-Edge`, `X-Cache-Status: MISS → HIT`. |
| **4** | **Dynamic Hash Sharding** | Partisi horizontal otomatis berdasarkan `hash(kode_resi)` ke beberapa node DB fisik | PostgreSQL 16 Declarative `PARTITION BY HASH(code)` + `postgres_fdw` ([`infra/db/migrations/04-hash-sharding.sql`](infra/db/migrations/04-hash-sharding.sql)) mendukung ekspansi dan reduksi shard (`2 → 3 → 2`) secara atomik via [`infra/db/sharding/expand-shards.ps1`](infra/db/sharding/expand-shards.ps1) tanpa kehilangan data. |
| **5** | **Failover 2 Perangkat (`RPO = 0`)** | Server 1 (Laptop 1 Aktif) ↔ LAN Sync WAL + Redis Replica + MinIO Mirror ↔ Server 2 (PC 2 Siaga + Watchdog 5s) | `synchronous_commit = on` + `synchronous_standby_names = 'ANY 1 (*)'` menjamin **RPO = 0 byte**; [`docker-compose.laptop-a.yml`](docker-compose.laptop-a.yml), [`docker-compose.laptop-b.yml`](docker-compose.laptop-b.yml), dan [`infra/db/replication/watchdog-server2.sh`](infra/db/replication/watchdog-server2.sh) otomatis mem-promote DB, Shard 1-2, dan Redis dalam 10 detik saat Server 1 mati. |

---

## 3. Diagram Arsitektur 2-Server (On-Premise HA, Sharding, dan DR)

![Diagram Arsitektur Cloud Enterprise Final LacakIn](docs/diagrams/diagram-arsitektur-cloud-lacakin.png)

```mermaid
flowchart TB
    Client["Pengguna · Browser (Publik dan Pegawai 5 Role)"]
    VIP["Single Entry Point · 01-gateway-vip-1 (:8000)\nMengarahkan ke Server 1 (Aktif) · Otomatis beralih ke Server 2 saat Server 1 mati"]
    Client --> VIP

    subgraph S1["SERVER 1 · PRIMARY (Laptop 1 - Aktif · 23 Kontainer Dasar)"]
        LB1["WAF + Honeypot + Load Balancer\n02-waf-lb-1 dan 02-waf-lb-2 (2x 0,5c · 128M)"]
        CDN1["Multi-Edge CDN + React SPA\n03-cdn-1..6 (0,35c · 96M/node)"]
        S3_1[("MinIO S3 Origin\n05-minio-1 (0,5c · 256M)\n22 statis + 332 uploads")]
        AUTH1["Login Server Stateless\n04-auth-1..10 (0,5c · 256M)"]
        RED1[("Redis PRIMARY\n05-redis-1 (0,25c · 96M)\nShared Session + Cache")]
        APP1["Backend Microservices\n04-tracking-1..10 dan 04-media-1..10"]
        POOL1["06-pgbouncer-rw/ro + 06-haproxy-db\n+ PostgreSQL HASH(code) Shard Router"]
        DBP1[("07-db-primary-1\n+ 07-db-replica-1..20")]
        SH1_A[("Shard 1 Primary\n07-db-shard-1 (0,4c · 160M)")]
        SH2_A[("Shard 2 Primary\n07-db-shard-2 (0,4c · 160M)")]
        BKP1["08-backup-1 + 08-autoheal-1\npg_dump SHA-256 + rclone GDrive 30h"]

        LB1 --> CDN1 -->|"proxy_cache MISS->HIT"| S3_1
        LB1 --> AUTH1 & APP1
        AUTH1 & APP1 <--> RED1
        APP1 --> POOL1
        POOL1 --> DBP1 & SH1_A & SH2_A
        DBP1 & SH1_A & SH2_A -.-> BKP1
    end

    subgraph S2["SERVER 2 · STANDBY DR (PC 2 - Hot Standby · 25 Kontainer)"]
        LB2_S["WAF + Honeypot + LB Siaga"]
        CDN2["Multi-Edge CDN + 08-minio-mirror-1"]
        RED2[("Redis REPLICA\nREPLICAOF Server 1")]
        DBP2[("DB Primary + Shard 1..2 REPLICA\nSync Streaming WAL (RPO = 0)")]
        WD2["08-watchdog-failover-1 (0,25c · 64M)\nCek Server 1 tiap 5 detik -> Auto-Promote 10s"]
    end

    VIP --> LB1
    VIP -.->|"Failover saat Server 1 mati"| LB2_S
    RED1 -.->|"LAN: Replikasi Sesi Redis"| RED2
    DBP1 & SH1_A & SH2_A -.->|"LAN: Sync WAL (RPO = 0)"| DBP2
    S3_1 -.->|"LAN: Mirror Media 5s"| CDN2
    WD2 -.->|"Ping 5s -> pg_promote + REPLICAOF NO ONE"| DBP2 & RED2
```

---

## 4. Struktur Direktori Monorepo

| Direktori | Isi Utama | Keterangan |
| :--- | :--- | :--- |
| [`apps/`](apps/) | `backend/`, `frontend/` | 3 Express.js Microservices (`auth`, `tracking`, `media`), unit test (`6/6 pass`), dan React 19 + TypeScript + Tailwind CSS v4 SPA. |
| [`infra/`](infra/) | `db/`, `backup/`, `gateway/`, `pooling/`, `storage/` | 4 skrip inisialisasi SQL bersih (`01-schema.sql`, `02-init-primary.sh`, `03-seed-data.sql`, `04-hash-sharding.sql`), replikasi & watchdog DR, sharding `expand-shards.ps1`, Nginx VIP/WAF/CDN, HAProxy, PgBouncer, MinIO, dan backup `rclone`. |
| [`loadtest/`](loadtest/) | `stress.js`, `auth-stress.js`, `cdn-stress.js`, `autoscaler.ps1`, `results/` | Skrip stress test Grafana k6, autoscaler horizontal berbasis CPU, dan hasil log pengujian. |
| [`docs/`](docs/) | `pdf/`, `docx/`, `markdown/`, `diagrams/` | Laporan Final UAS (PDF dan DOCX), 12 diagram pemodelan (Arsitektur, UML, DFD, ERD, BPMN), 16 screenshot bukti, dan panduan testing UAS. |

---

## 5. Cara Menjalankan dan Menguji 5 Pilar

### A. Menyalakan Sistem (1 Laptop / Mode Standar)
```powershell
Copy-Item .env.example .env
npm --prefix apps/frontend install
npm --prefix apps/frontend run build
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
.\infra\backup\setup-gdrive.ps1
```
*(Membuka OAuth Google Drive di browser, menyimpan token secara lokal di `infra/backup/rclone.conf` yang sudah masuk `.gitignore`, lalu menyinkronkan `.dump` Primary + tiap Shard ke folder `LacakIn-Backups` dengan retensi 30 hari).*

### D. Perintah Verifikasi Cepat via Terminal (PowerShell)
```powershell
# 1. Unit Test Backend (6/6)
npm --prefix apps/backend test

# 2. Bukti Multi-Edge CDN + Origin MinIO S3 (/logo.svg, /images/*, /uploads/*)
1..4 | ForEach-Object { curl.exe --noproxy "*" -s -I "http://localhost:8000/images/hero-delivery-van.webp" | Select-String "X-Origin-Storage|X-CDN-Edge|X-Cache-Status" }

# 3. Bukti Sharding Database Otomatis (Shard 1 vs Shard 2)
docker exec lacakin-srv1-07-db-shard-1 psql -U logistik -d logistik_shard -c "SELECT 'shard-1' AS node, count(*) AS shipments FROM shipments_shard_data;"
docker exec lacakin-srv1-07-db-shard-2 psql -U logistik -d logistik_shard -c "SELECT 'shard-2' AS node, count(*) AS shipments FROM shipments_shard_data;"

# 4. Bukti Replikasi Sinkron RPO = 0 (sync_state = quorum/sync, sent_lsn == flush_lsn)
docker exec lacakin-srv1-07-db-primary-1 psql -U logistik -d logistik -c "SELECT application_name, state, sync_state, sent_lsn, flush_lsn FROM pg_stat_replication;"

# 5. Bukti WAF & Honeypot (HTTP 403 Forbidden)
curl.exe --noproxy "*" -i "http://localhost:8000/api/reference?q=1+union+select+1"
curl.exe --noproxy "*" -i "http://localhost:8000/wp-admin"
```

---

## 6. Akun Pegawai Default (`APP_ENV=dev`)
| Role | Username / Kode | Kata Sandi |
| :--- | :--- | :--- |
| **Superadmin** | `superadmin` / `SUP-0001` | `super123` |
| **Admin** | `admin` / `ADM-0001` | `admin123` |
| **Operator** | `operator` / `OPR-0001` | `op123` |
| **Supervisor** | `supervisor` / `SPV-0001` | `spv123` |
| **Kurir** | `kurir` / `KUR-0001` | `kurir123` |
