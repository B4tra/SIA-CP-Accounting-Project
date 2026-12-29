# Panduan Deployment Production — SIA (Sistem Informasi Akuntansi)

Panduan ini menjelaskan langkah deployment aplikasi **SIA** ke VPS Linux (Ubuntu/Debian) menggunakan **Docker Compose**, **Caddy Reverse Proxy (HTTPS otomatis)**, **MySQL 8.0**, dan **GitHub Actions CD**.

---

## 1. Spesifikasi Minimum & Persiapan VPS

- **OS**: Ubuntu 22.04 / 24.04 LTS atau Debian 12
- **Spesifikasi**: Minimal 2 vCPU, 2 GB RAM (+ 2 GB Swap), 20 GB Disk
- **Firewall (UFW)**: Buka hanya port SSH (`22`), HTTP (`80`), dan HTTPS (`443`):
  ```bash
  sudo ufw allow OpenSSH
  sudo ufw allow 80/tcp
  sudo ufw allow 443/tcp
  sudo ufw allow 443/udp
  sudo ufw enable
  ```
- **Swap 2 GB** (disarankan untuk VPS 2 GB RAM):
  ```bash
  sudo fallocate -l 2G /swapfile
  sudo chmod 600 /swapfile
  sudo mkswap /swapfile
  sudo swapon /swapfile
  echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
  ```
- **Instal Docker Engine & Docker Compose Plugin**:
  Ikuti dokumentasi resmi Docker (`apt` repository) lalu pastikan user non-root Anda tergabung di grup `docker`:
  ```bash
  sudo usermod -aG docker $USER
  ```

---

## 2. Pengaturan DNS Domain

Tambahkan **A Record** pada DNS provider domain Anda:
- **Host / Name**: `sia` (atau `@` untuk root domain)
- **Type**: `A`
- **Value**: IP publik VPS Anda

Pastikan propagasi DNS sudah mengarah ke IP VPS sebelum menjalankan Caddy agar sertifikat Let's Encrypt langsung terbit.

---

## 3. Setup Direktori `/opt/sia` dan File `.env` di VPS

1. Buat direktori kerja di VPS:
   ```bash
   sudo mkdir -p /opt/sia/backups /opt/sia/scripts
   sudo chown -R $USER:$USER /opt/sia
   ```
2. Salin isi `deploy/.env.example` ke `/opt/sia/.env` dan isi seluruh nilai rahasianya:
   ```bash
   cp deploy/.env.example /opt/sia/.env
   nano /opt/sia/.env
   ```
   Pastikan Anda mengganti:
   - `APP_DOMAIN` & `ACME_EMAIL`
   - `GHCR_IMAGE` (huruf kecil, contoh: `username/sia-cp-accounting-project`)
   - `MYSQL_PASSWORD` & `MYSQL_ROOT_PASSWORD`
   - `SEED_ADMIN_EMAIL` & `SEED_ADMIN_PASSWORD` (untuk akun Admin pertama kali)

---

## 4. Pengaturan GitHub Secrets (Environment `production`)

Di repository GitHub, buka **Settings → Environments → New environment (`production`)**, lalu tambahkan **Environment secrets**:
- `VPS_HOST`: IP publik atau hostname VPS
- `VPS_USER`: User SSH di VPS (mis. `ubuntu` atau `deploy`)
- `VPS_PORT`: Port SSH (opsional, default `22`)
- `VPS_SSH_KEY`: Private key SSH untuk akses ke VPS
- `GHCR_PAT`: Personal Access Token dengan scope `read:packages` (diperlukan jika repository/package GHCR bersifat private)

---

## 5. Deployment Pertama & Verifikasi

1. Push commit ke branch `main` atau jalankan **Actions → CD → Run workflow**.
2. Pipeline akan menjalankan `verify` (build + seluruh xUnit tests), `build-and-push` ke `ghcr.io`, lalu `deploy` ke `/opt/sia` di VPS.
3. Verifikasi di browser:
   - Buka `https://<APP_DOMAIN>/health` → harus mengembalikan `Healthy`.
   - Buka `https://<APP_DOMAIN>/login` → pastikan sertifikat HTTPS aktif dan login menggunakan `SEED_ADMIN_EMAIL`.

---

## 6. Backup, Restore, & Rollback

- **Backup otomatis**: berjalan harian di kontainer `sia-db-backup` dan menyimpan file `.sql.gz` di `/opt/sia/backups` (retensi default 14 hari).
- **Backup manual**:
  ```bash
  cd /opt/sia
  docker compose -f docker-compose.prod.yml run --rm --no-deps mysql-backup /bin/sh /scripts/backup.sh
  ```
- **Restore database**:
  ```bash
  cd /opt/sia
  set -a && . ./.env && set +a
  ./scripts/restore.sh /opt/sia/backups/sia_db_YYYYMMDD_HHMMSS.sql.gz
  ```
- **Rollback manual ke tag image sebelumnya**:
  ```bash
  cd /opt/sia
  IMAGE_TAG=sha-<commit_sebelumnya> docker compose -f docker-compose.prod.yml up -d sia-web
  ```
