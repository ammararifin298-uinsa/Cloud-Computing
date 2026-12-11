# =============================================================================
# LacakIn DR - Setup Otomatis Off-Site Backup ke Google Drive (rclone OAuth)
# Scope aman: drive.file (hanya mengakses folder/file yang dibuat oleh LacakIn)
# =============================================================================
$ErrorActionPreference = 'Stop'
$rootDir = Resolve-Path (Join-Path $PSScriptRoot '..\..')
$confPath = Join-Path $PSScriptRoot 'rclone.conf'
$envPath = Join-Path $rootDir '.env'

Write-Host "=== Setup Google Drive Backup LacakIn ===" -ForegroundColor Cyan

# 1. Cari rclone.exe atau unduh versi portabel resmi ke folder TEMP
$rcloneExe = (Get-Command rclone -ErrorAction SilentlyContinue).Source
if (-not $rcloneExe) {
    $tempDir = Join-Path $env:TEMP 'lacakin-rclone'
    $cachedExe = Get-ChildItem -Path $tempDir -Filter 'rclone.exe' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($cachedExe) {
        $rcloneExe = $cachedExe.FullName
    } else {
        Write-Host "[1/4] Mengunduh rclone portabel resmi ke $tempDir ..." -ForegroundColor Yellow
        New-Item -ItemType Directory -Force -Path $tempDir | Out-Null
        $zipPath = Join-Path $tempDir 'rclone.zip'
        Invoke-WebRequest -Uri 'https://downloads.rclone.org/rclone-current-windows-amd64.zip' -OutFile $zipPath
        Expand-Archive -Path $zipPath -DestinationPath $tempDir -Force
        Remove-Item $zipPath -Force
        $rcloneExe = (Get-ChildItem -Path $tempDir -Filter 'rclone.exe' -Recurse | Select-Object -First 1).FullName
    }
}

$env:HTTP_PROXY = ""
$env:HTTPS_PROXY = ""
$env:NO_PROXY = "127.0.0.1,localhost"

Write-Host "[2/4] Membuka browser untuk login Google Drive (pilih akun ammar.arifin298@gmail.com)..." -ForegroundColor Yellow
Write-Host "      Klik 'Allow / Izinkan' di browser, lalu tunggu proses ini selesai otomatis." -ForegroundColor Gray

$prevEap = $ErrorActionPreference
$ErrorActionPreference = 'Continue'
$rcloneLines = @()
& $rcloneExe authorize "drive" 2>&1 | ForEach-Object {
    $line = $_.ToString()
    Write-Host $line
    $rcloneLines += $line
}
$output = $rcloneLines -join "`n"
$ErrorActionPreference = $prevEap

if ($output -match '(\{"access_token":.+?\})') {
    $tokenJson = $Matches[1].Trim()
} else {
    Write-Host $output -ForegroundColor Red
    throw "Gagal menangkap token OAuth dari rclone. Pastikan Anda menekan 'Allow' di browser."
}

# 3. Simpan konfigurasi ke infra/backup/rclone.conf (sudah masuk .gitignore)
@"
[gdrive]
type = drive
scope = drive.file
token = $tokenJson
"@ | Set-Content -Path $confPath -Encoding UTF8

Write-Host "[3/4] Token tersimpan aman di infra/backup/rclone.conf (gitignored)." -ForegroundColor Green

# 4. Aktifkan RCLONE_REMOTE di .env dan restart lacakin-backup
if (Test-Path $envPath) {
    $envLines = Get-Content $envPath
    if ($envLines -match '^RCLONE_REMOTE=') {
        $envLines = $envLines -replace '^RCLONE_REMOTE=.*', 'RCLONE_REMOTE=gdrive:LacakIn-Backups'
    } else {
        $envLines += 'RCLONE_REMOTE=gdrive:LacakIn-Backups'
    }
    $envLines | Set-Content -Path $envPath -Encoding UTF8
} else {
    "RCLONE_REMOTE=gdrive:LacakIn-Backups" | Set-Content -Path $envPath -Encoding UTF8
}

Write-Host "[4/4] Me-restart kontainer lacakin-backup & menguji koneksi Google Drive..." -ForegroundColor Yellow
Push-Location $rootDir
try {
    docker compose up -d backup
    Start-Sleep -Seconds 3
    docker exec lacakin-backup rclone mkdir gdrive:LacakIn-Backups
    $latestDump = Get-ChildItem -Path (Join-Path $rootDir 'backups') -Filter 'logistik_*.dump' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($latestDump) {
        Write-Host "      Mengunggah snapshot terbaru ($($latestDump.Name)) ke gdrive:LacakIn-Backups ..." -ForegroundColor Cyan
        docker exec lacakin-backup rclone copy "/backups/$($latestDump.Name)" gdrive:LacakIn-Backups
        if (Test-Path "$($latestDump.FullName).sha256") {
            docker exec lacakin-backup rclone copy "/backups/$($latestDump.Name).sha256" gdrive:LacakIn-Backups
        }
    }
    Write-Host "`n=== BERHASIL! Isi folder Google Drive (LacakIn-Backups): ===" -ForegroundColor Green
    docker exec lacakin-backup rclone ls gdrive:LacakIn-Backups
} finally {
    Pop-Location
}
