# Panduan Lengkap Persiapan & Testing UAS — LacakIn v2.6.0 (`logistik-dr`)

> **Kelompok 6 — Cloud Computing (Senin Pagi)**
> **Arsitektur Referensi:** `pdf-docs/Arsitektur_LacakIn_Final.pdf` & halaman live `http://localhost:8000/arsitektur`
> **Spesifikasi Server (Laptop 1 & Laptop 2):** Lenovo 83EQ (IdeaPad Slim 3 14IAH8) · Intel Core i5-12450H (8c/12t) · 16 GB LPDDR5 · 477 GB NVMe · Docker Desktop WSL2 (12 vCPU / 7,6 GB RAM) · Koneksi Wi-Fi Lokal.

---

## 1. Checklist Persiapan (15 Menit Sebelum Demo UAS)

Jalankan perintah berikut di PowerShell dari root folder proyek (`logistik-dr`):

```powershell
# 1. Pastikan seluruh 22 container lacakin-srv1 berstatus Up (healthy)
docker ps --filter "name=lacakin-srv1" --format "{{.Names}}`t{{.Status}}" | Sort-Object

# 2. Pastikan unit test backend lulus 6/6
npm --prefix apps/backend test

# 3. Pastikan TypeScript frontend bersih (0 error)
.\apps\frontend\node_modules\.bin\tsc.cmd -p apps/frontend/tsconfig.json --noEmit

# 4. Cek kesehatan endpoint utama (pakai --noproxy "*" agar aman di Wi-Fi kampus)
curl.exe --noproxy "*" -s "http://127.0.0.1:8000/api/cluster-info"
```

### Akun Login Default (`APP_ENV=dev`)
| Role | Username | Password | Kegunaan Saat Demo |
| :--- | :--- | :--- | :--- |
| **Superadmin** | `superadmin` | `super123` | Akses penuh `/arsitektur`, `/backup`, `/pegawai`, `/pengiriman`, `/kirim`, `/checkpoint` |
| **Admin** | `admin` | `admin123` | Manajemen pengiriman & operasional |
| **Operator** | `operator` | `op123` | Input order loket (`/kirim`) & checkpoint |
| **Kurir** | `kurir` | `kurir123` | Update status & upload foto bukti pengiriman (`/checkpoint`) |

> **Catatan Wi-Fi Kampus:** Jika di jaringan kampus aktif HTTP proxy, selalu gunakan `curl.exe --noproxy "*"` saat uji terminal, dan bersihkan proxy jika `git push`:
> ```powershell
> $env:HTTP_PROXY=""; $env:HTTPS_PROXY=""; git -c http.proxy="" -c https.proxy="" push origin main
> ```

---

## 2. Skenario Testing 5 Pilar Wajib UAS

### Pilar 1 — Login Multi-Server & Shared Session (Redis + 2 Auth Nodes)

**Tujuan:** Membuktikan bahwa login dilayani secara load-balanced oleh 2 node `auth-service` (`lacakin-srv1-04-auth-1` & `lacakin-srv1-04-auth-2`), sesi tersimpan terpusat di Redis (`lacakin-srv1-05-redis-1`), dan jika salah satu node auth mati, user **tidak ter-logout**.

**Langkah Testing:**
1. Buka `http://localhost:8000/login` dan login sebagai `superadmin` / `super123`.
2. Cek di PowerShell bahwa request ke `/api/auth/me` atau `/api/cluster-info` menampilkan header `X-App-Node` dengan format `srv1-<service>-<id>`:
   ```powershell
   1..6 | ForEach-Object {
     curl.exe --noproxy "*" -sD - -o NUL "http://127.0.0.1:8000/api/cluster-info" |
       Select-String "X-LB-Node|X-App-Node"
   }
   ```
   **Expected Output:** `X-App-Node` bergantian antara 2 node `srv1-tracking-xxxxxx`.
3. Cek key sesi tersimpan di Redis:
   ```powershell
   docker exec lacakin-srv1-05-redis-1 redis-cli KEYS "lacakin:*"
   ```
   **Expected Output:** Muncul `lacakin:sess:<user_id>` dan `lacakin:ref:v1`.
4. **Uji Matikan 1 Node Auth (Zero-Logout):**
   ```powershell
   docker stop lacakin-srv1-04-auth-1
   ```
   - Refresh halaman browser (`F5`) dan buka `/profil` atau `/dashboard` → **user tetap login normal tanpa error**.
   - Nyalakan kembali:
   ```powershell
   docker start lacakin-srv1-04-auth-1
   ```

---

### Pilar 2 — Horizontal Auto-Scaling (Microservices, CDN, & DB Read Replica)

**Tujuan:** Membuktikan layanan dapat bertambah dan berkurang node secara otomatis mengikuti beban CPU, maupun secara manual on-demand.

**Langkah Testing A — Demo Auto-Scaler Otomatis (2 Terminal):**
- **Terminal 1 (Jalankan Pengawas Auto-Scaler):**
  ```powershell
  .\loadtest\autoscaler.ps1 -UpCpu 50 -DownCpu 15 -Interval 5 -DownCycles 2
  ```
- **Terminal 2 (Jalankan Beban Stress Test k6):**
  ```powershell
  .\loadtest\run-test.ps1 -Name uas-demo -Script stress.js -Hold 30s -Ramp 10s
  ```
- **Expected Output:**
  - Terminal 1 menampilkan `scale_up 2->3` saat CPU melewati threshold dan mencatat log di `loadtest/results/autoscale.csv`.
  - Dashboard k6 live dapat dibuka di `http://localhost:5665`.

**Langkah Testing B — Demo Scale Cepat On-Demand (Jika Waktu Presentasi Terbatas):**
```powershell
# Tambah tracking-service menjadi 4 node dan db-replica menjadi 3 node
docker compose up -d --no-recreate --scale 04-tracking=4 04-tracking
docker compose up -d --no-recreate --scale 07-db-replica=3 07-db-replica

# Verifikasi jumlah container bertambah
docker ps --filter "name=lacakin-srv1-04-tracking" --format "{{.Names}}`t{{.Status}}"
docker ps --filter "name=lacakin-srv1-07-db-replica" --format "{{.Names}}`t{{.Status}}"

# Kembalikan ke default 2 node setelah demo
docker compose up -d --no-recreate --scale 04-tracking=2 04-tracking
docker compose up -d --no-recreate --scale 07-db-replica=2 07-db-replica
```

---

### Pilar 3 — Multi-Edge CDN + 100% MinIO S3 Object Storage

**Tujuan:** Membuktikan seluruh media (banner `/images/*` dan foto bukti pengiriman `/uploads/*`) disimpan 100% di MinIO S3 dan didistribusikan melalui 2 Edge CDN (`lacakin-srv1-03-cdn-1` & `lacakin-srv1-03-cdn-2`) dengan cache `MISS -> HIT`.

**Langkah Testing:**
1. **Verifikasi Header CDN & Origin MinIO S3:**
   ```powershell
   1..4 | ForEach-Object {
     Write-Host "--- Request $_ ---"
     curl.exe --noproxy "*" -sI "http://127.0.0.1:8000/images/banner-bukti-foto.webp" |
       Select-String "HTTP/|X-LB-Node|X-Origin-Storage|X-CDN-Edge|X-Cache-Status"
   }
   ```
   **Expected Output:**
   - `HTTP/1.1 200 OK`
   - `X-Origin-Storage: minio-s3`
   - `X-CDN-Edge: cdn-<id>` (terlihat bergantian antara 2 edge CDN)
   - `X-Cache-Status: MISS` pada request awal di tiap edge, lalu `HIT` pada request berikutnya.
2. **Verifikasi Visual di MinIO Console:**
   - Buka `http://localhost:9001` (jika port 9001 dipublish via `laptop-a.yml`) atau cek isi bucket lewat terminal:
   ```powershell
   docker exec lacakin-srv1-05-minio-1 ls /data/lacakin-media/images | Measure-Object -Line
   ```
   - Jelaskan alur akses MinIO: **WRITE** hanya dari `04-media` (upload bukti foto) & sinkronisasi aset awal; **READ** melalui `03-cdn-1..2` (reverse proxy + cache) menuju MinIO.

---

### Pilar 4 — Dynamic Automatic Database Sharding (`2 -> 3..5` Shards)

**Tujuan:** Membuktikan data resi dan tracking events dipartisi otomatis menggunakan PostgreSQL 16 Declarative `PARTITION BY HASH(code)` + `postgres_fdw`, dan jumlah shard dapat ditambah secara dinamis dari 2 menjadi 3–5 shard tanpa kehilangan data.

**Langkah Testing:**
1. **Cek Distribusi Shard Awal (2 Shard Aktif):**
   ```powershell
   docker exec lacakin-srv1-07-db-shard-1 psql -U logistik -d logistik_shard -c "SELECT 'shard-1' AS node, count(*) AS shipments, (SELECT count(*) FROM tracking_events_shard_data) AS events FROM shipments_shard_data;"
   docker exec lacakin-srv1-07-db-shard-2 psql -U logistik -d logistik_shard -c "SELECT 'shard-2' AS node, count(*) AS shipments, (SELECT count(*) FROM tracking_events_shard_data) AS events FROM shipments_shard_data;"
   ```
   **Expected Output:** `shard-1` = 45 shipments (165 events), `shard-2` = 34 shipments (120 events) → total **79 resi aktif** (100% sinkron dengan tabel utama `shipments WHERE deleted_at IS NULL`).
2. **Cek Routing Resi Spesifik di UI `/arsitektur` atau API:**
   ```powershell
   curl.exe --noproxy "*" -s "http://127.0.0.1:8000/api/cluster-info?code=LCK-EXP-261127-000022"
   ```
   **Expected Output:** Menunjukkan `physical_container: "lacakin-srv1-07-db-shard-1"` dan `hash_rule: "MODULUS 2, REMAINDER 0"`.
3. **Demo Dynamic Shard Expansion (`2 -> 3` Shards + Auto-Rebalance):**
   ```powershell
   .\infra\db\sharding\expand-shards.ps1 -TargetShards 3
   ```
   - Cek `/api/cluster-info` atau refresh halaman `/arsitektur`:
     `active_shards` otomatis berubah menjadi **3**, data terdistribusi ulang ke `shard-1`, `shard-2`, dan `shard-3` dengan total tetap utuh!
4. **Kembalikan ke 2 Shard (Opsional Pasca Demo):**
   ```powershell
   .\infra\db\sharding\expand-shards.ps1 -TargetShards 2
   docker compose -f docker-compose.yml -f docker-compose.shards-extra.yml stop db-shard-3
   ```

---

### Pilar 5 — High Availability & Failover Tanpa Data Hilang (`RPO = 0`)

#### A. Pengujian di 1 Laptop (Synchronous Replication + VIP LB Failover + DR Restore)

1. **Bukti Replikasi Sinkron `RPO = 0` (`sync_state = quorum`, lag = 0):**
   ```powershell
   docker exec lacakin-srv1-07-db-primary-1 psql -U logistik -d logistik -c "SHOW synchronous_commit; SHOW synchronous_standby_names; SELECT application_name, state, sync_state, sent_lsn, flush_lsn, (sent_lsn = flush_lsn) AS zero_lag FROM pg_stat_replication;"
   ```
   **Expected Output:** `synchronous_commit = on`, `synchronous_standby_names = ANY 1 (*)`, `sync_state = quorum`, `zero_lag = t`.

2. **Bukti Single Entry Point VIP Failover (`lb-1` mati → otomatis pindah `lb-2` di port `:8000`):**
   ```powershell
   # Cek LB aktif saat normal
   curl.exe --noproxy "*" -sI "http://127.0.0.1:8000/" | Select-String "HTTP/|X-LB-Node"

   # Matikan LB-1
   docker stop lacakin-srv1-02-waf-lb-1

   # Akses URL yang sama (:8000) -> tetap 200 OK, dilayani oleh lb-2!
   curl.exe --noproxy "*" -sI "http://127.0.0.1:8000/" | Select-String "HTTP/|X-LB-Node"

   # Nyalakan kembali LB-1
   docker start lacakin-srv1-02-waf-lb-1
   ```

3. **Uji Otomatis Disaster Recovery Lengkap (D1, D2, D4, D6 + Pengukuran RTO):**
   ```powershell
   .\infra\backup\dr-test.ps1
   ```
   **Expected Output:** Mematikan paksa `lacakin-srv1-07-db-primary-1`, memulihkan dari backup terverifikasi SHA-256, dan berhasil menerima input tracking baru dengan **RTO hanya beberapa detik** (target ≤ 15 menit).

#### B. Pengujian Full Failover 2 Laptop via Wi-Fi (Server 1 Aktif → Server 2 Cadangan)

1. **Persiapan Jaringan (Laptop 1 & Laptop 2 terhubung ke Wi-Fi / Hotspot yang sama):**
   - Di **Laptop 1**, cek IP lokal (`ipconfig`, misal `192.168.1.10`) dan buka port firewall Windows (Run PowerShell as Administrator):
     ```powershell
     New-NetFirewallRule -DisplayName "LacakIn-DR-Ports" -Direction Inbound -Protocol TCP -LocalPort 5432,5433,5434,6379,8000,9000,9001 -Action Allow
     ```
2. **Jalankan Laptop 1 (Server 1 — Primary Aktif):**
   ```powershell
   $env:SERVER_ID="srv1"
   docker compose -f docker-compose.yml -f docker-compose.laptop-a.yml up -d
   ```
3. **Jalankan Laptop 2 (Server 2 — Standby Siaga):**
   ```powershell
   $env:SERVER_ID="srv2"
   $env:SERVER_1_IP="192.168.1.10"   # Ganti dengan IP Wi-Fi Laptop 1
   docker compose -f docker-compose.yml -f docker-compose.laptop-b.yml up -d
   ```
   - Verifikasi replikasi lintas laptop di Laptop 1 (`pg_stat_replication` menampilkan `laptop2_primary_replica` dengan `sync_state = quorum`) dan `lacakin-srv2-08-minio-mirror-1` menyalin bucket MinIO secara real-time.
4. **Simulasi Bencana (Matikan Laptop 1 / Putus Wi-Fi Laptop 1):**
   - Pantau log watchdog di Laptop 2:
     ```powershell
     docker logs -f lacakin-srv2-08-watchdog-failover-1
     ```
   - **Expected Output:** Dalam ≤ 10 detik (2x gagal ping @ 5 detik), watchdog otomatis menjalankan `pg_promote()` pada `db-primary`, `db-shard-1`, `db-shard-2` dan `REPLICAOF NO ONE` pada Redis.
   - Buka `http://localhost:8000` di Laptop 2 → **seluruh data resi terakhir tetap ada (RPO = 0), foto bukti di MinIO lengkap, dan sesi login tetap aktif**.

---

## 3. Skenario Testing Keamanan, Backup Off-Site, & Fungsional Web

### A. WAF (Web Application Firewall) & Honeypot
```powershell
# 1. Simulasi serangan SQL Injection -> diblokir WAF (403 JSON)
curl.exe --noproxy "*" -si "http://127.0.0.1:8000/api/reference?q=1+union+select+1"

# 2. Simulasi Scanner User-Agent -> diblokir WAF (403 JSON)
curl.exe --noproxy "*" -si -A "sqlmap/1.7" "http://127.0.0.1:8000/api/reference"

# 3. Simulasi akses jebakan Honeypot -> dicatat & diblokir (403 JSON, X-WAF-Action: HONEYPOT)
curl.exe --noproxy "*" -si "http://127.0.0.1:8000/wp-admin"
```
**Expected Output:** Semua mengembalikan `HTTP/1.1 403 Forbidden`, `Content-Type: application/json`, dan header `X-WAF-Action: BLOCKED` atau `HONEYPOT`.

### B. Off-Site Backup Google Drive (`rclone`)
```powershell
docker logs --tail 25 lacakin-srv1-08-backup-1
```
**Expected Output:**
- `OK dan verified: /backups/logistik_*.dump` + `.sha256`
- `Shard-1 dump OK` & `Shard-2 dump OK`
- `[backup] Cloud Sync OK: /backups/logistik_*.dump (+ shards) -> gdrive:LacakIn-Backups`
- Tunjukkan folder **`LacakIn-Backups`** di Google Drive browser sebagai bukti backup off-site retensi 30 hari.

### C. Alur Demo Fungsional Aplikasi Web (`http://localhost:8000`)
1. **`/beranda`** — Tunjukkan landing page LacakIn & banner yang dilayani dari CDN → MinIO S3.
2. **`/tarif`** — Hitung ongkir antar kota Jawa Timur (otomatis hitung berat aktual vs volumetrik & rekomendasi armada).
3. **`/lacak`** — Masukkan nomor resi (contoh `LCK-EXP-261127-000022`):
   - Tunjukkan proteksi privasi verifikasi **4 digit terakhir nomor HP**.
   - Tunjukkan detail pengiriman, **berat paket tampil akurat**, timeline, dan foto bukti dari CDN MinIO.
   - Klik **Cetak Resi Lengkap** → tunjukkan resi barcode Code128 pas **1 halaman penuh** (rapi tanpa foto bukti).
4. **`/kirim`** (setelah login) — Buat resi baru → tunjukkan resi langsung masuk ke database utama, ter-replikasi ke replica, dan otomatis ter-hash ke `db-shard-1` atau `db-shard-2`.
5. **`/checkpoint`** — Update status resi + upload foto bukti → tersimpan di MinIO S3 dan langsung muncul via CDN.
6. **`/arsitektur`** — Tunjukkan halaman telemetri live (Redis, Synchronous Replication `RPO = 0`, Dynamic Shards `2..5`, dan diagram arsitektur yang 100% selaras dengan `pdf-docs/Arsitektur_LacakIn_Final.pdf`).

---

## 4. Cheat Sheet Jawaban Cepat Pertanyaan Dosen Penguji

| Pertanyaan Dosen | Jawaban Singkat & Tepat |
| :--- | :--- |
| **Aliran data dari user ke mana dulu? WAF dulu atau Load Balancer dulu?** | Berurutan: **User → Gateway VIP (`:8000`) → WAF Edge Filtering (blokir SQLi/XSS/Scanner & Honeypot) → Load Balancer (`waf-lb-1`/`waf-lb-2`) → CDN (`03-cdn-1..2`) untuk statis/media atau Microservices (`04-auth`, `04-tracking`, `04-media`) untuk API.** |
| **Siapa saja yang punya akses ke MinIO?** | **Terisolasi ketat:** **WRITE** hanya dari `04-media` (upload bukti foto) dan `minio-mirror` (sinkronisasi ke Server 2). **READ** hanya melalui `03-cdn-1..2` (reverse proxy cache). Client tidak pernah menyentuh MinIO langsung. |
| **Kenapa shard cuma 2? Bagaimana kalau beban naik?** | Default berjalan **2 shard** (`MODULUS 2`) agar efisien di RAM 7,6 GB, tetapi arsitekturnya **dinamis (2 s.d. 5 shard)** menggunakan `PARTITION BY HASH(code)` + `postgres_fdw` dan bisa di-scale out kapan saja dengan `.\infra\db\sharding\expand-shards.ps1 -TargetShards 3..5`. |
| **Bagaimana jalur komunikasi Backup & Monitoring?** | `08-backup-1` membaca dump dari `06-haproxy-db` (Read Replica, agar tidak membebani Primary) + tiap `db-shard-1..5`, memvalidasi `pg_restore --list` + `sha256sum`, lalu sinkronisasi off-site ke Google Drive via `rclone`. `08-autoheal-1` memantau healthcheck Docker socket tiap 5 detik untuk auto-restart container unhealthy. |
| **Siapa yang mengirim dan menerima sinkronisasi antar 2 Laptop?** | **Laptop 1 (Server 1 Aktif)** bertindak sebagai pengirim (*Primary / Publisher*): membuka WAL Streaming `synchronous_commit=on` (`quorum`) untuk DB & Shard, Redis Master, dan sumber MinIO. **Laptop 2 (Server 2 Cadangan)** bertindak sebagai penerima (*Standby / Subscriber*): menerima WAL streaming, `REPLICAOF` Redis, dan `mc mirror --watch` MinIO, serta dipantau `08-watchdog-failover-1`. |
| **Kenapa tidak kehilangan data saat Laptop 1 mati (`RPO = 0`)?** | Karena `synchronous_commit = on` dan `synchronous_standby_names = 'ANY 1 (*)'`. Transaksi di Primary baru dinyatakan commit setelah WAL benar-benar di-flush ke disk Standby (`sent_lsn == flush_lsn`). |

---

## 5. Troubleshooting Cepat Saat Demo

- **Tampilan web masih versi lama:** Tekan `Ctrl + Shift + R` (Hard Reload).
- **`curl.exe` error `Port 8000 not allowed`:** Tambahkan `--noproxy "*"` karena proxy Wi-Fi kampus.
- **Ada container status `unhealthy`:** Tunggu 5–15 detik karena `lacakin-srv1-08-autoheal-1` otomatis me-restart container yang unhealthy, atau cek log dengan `docker logs --tail 30 <nama_container>`.
- **Membersihkan data uji pasca stress test / DR test:** Jalankan `.\run.ps1` lalu pilih menu **`9`** (hapus resi `LOAD-*`).
