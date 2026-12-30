# Panduan Deployment di Laptop Windows + Domain (Cloudflare Tunnel)

Panduan ini menjelaskan cara menjalankan aplikasi **SIA** menggunakan **Docker Desktop** di laptop Windows dan menghubungkannya ke **domain Anda** secara gratis menggunakan **Cloudflare Tunnel** (tanpa perlu sewa VPS dan tanpa setting port-forwarding di router).

> **Catatan:** Selama laptop server menyala, terhubung ke internet, dan Docker berjalan, aplikasi dapat diakses dari mana saja melalui domain Anda.

---

## Tahap 1: Instal Docker Desktop di Laptop Server

1. Download **Docker Desktop for Windows** (gratis) dari:
   `https://www.docker.com/products/docker-desktop/`
   *(Atau jalankan di PowerShell: `winget install Docker.DockerDesktop`)*
2. Jalankan installer hingga selesai (jika diminta mengaktifkan **WSL 2** atau restart Windows, ikuti saja).
3. Buka aplikasi **Docker Desktop** dan tunggu sampai status di pojok kiri bawah bertuliskan **Engine running** (ikon hijau).
4. Cek di PowerShell bahwa Docker sudah aktif:
   ```powershell
   docker --version
   docker compose version
   ```

---

## Tahap 2: Sambungkan Domain ke Cloudflare (Gratis)

1. Buat akun gratis di `https://dash.cloudflare.com` (atau login jika sudah punya).
2. Klik **Add a site / Add a domain**, masukkan nama domain yang sudah dibeli (misalnya `tokoaki.my.id`), lalu pilih paket **Free ($0)**.
3. Cloudflare akan menampilkan 2 alamat **Nameserver** (misalnya `ada.ns.cloudflare.com` dan `bob.ns.cloudflare.com`).
4. Buka website tempat Anda/teman Anda membeli domain, masuk ke pengaturan **Nameserver / DNS**, lalu ganti Nameserver lama dengan 2 Nameserver dari Cloudflare tersebut.
5. Tunggu hingga status domain di Cloudflare menjadi **Active** (biasanya 5–30 menit).

---

## Tahap 3: Buat Cloudflare Tunnel (Gratis)

1. Di dashboard Cloudflare, buka menu **Zero Trust** (di sidebar kiri) → pilih paket **Free ($0)** jika baru pertama kali membuka Zero Trust.
2. Masuk ke **Networks → Tunnels → Create a tunnel**.
3. Pilih tipe **Cloudflared** → beri nama tunnel (misalnya `sia-laptop`) → klik **Save tunnel**.
4. Pada halaman berikutnya (bagian **Install and run a connector**), pilih **Docker** dan salin nilai **token** panjang yang muncul setelah `--token` (simpan token ini untuk Tahap 4).
5. Klik **Next**, lalu di bagian **Public Hostname** isi:
   - **Subdomain**: `sia` (atau kosongkan jika ingin memakai domain utama)
   - **Domain**: pilih domain Anda
   - **Service Type**: `HTTP`
   - **URL**: `sia-web:8080`
6. Klik **Save tunnel**.

---

## Tahap 4: Siapkan `.env.laptop` dan Jalankan Server

1. Buka PowerShell dan masuk ke folder proyek:
   ```powershell
   cd C:\SIA-CP-Accounting-Project
   ```
2. Salin template `deploy/.env.laptop.example` menjadi `deploy/.env.laptop`:
   ```powershell
   Copy-Item deploy\.env.laptop.example deploy\.env.laptop
   ```
3. Buka `deploy/.env.laptop` di editor (VS Code / Notepad) dan ganti nilainya:
   - `MYSQL_PASSWORD` & `MYSQL_ROOT_PASSWORD`: isi password kuat (jangan ada spasi).
   - `SEED_ADMIN_EMAIL` & `SEED_ADMIN_PASSWORD`: email & password akun Admin untuk login pertama kali (minimal 8 karakter).
   - `CLOUDFLARE_TUNNEL_TOKEN`: tempel token Tunnel dari Tahap 3.
4. Jalankan seluruh container (MySQL, SIA Web, Cloudflare Tunnel, dan Backup):
   ```powershell
   docker compose --env-file deploy\.env.laptop -f deploy\docker-compose.laptop.yml up -d --build
   ```
   *(Pertama kali dijalankan akan mengunduh image MySQL/Cloudflared dan mem-build aplikasi, tunggu sekitar 2–5 menit).*

---

## Tahap 5: Verifikasi

1. Cek status container:
   ```powershell
   docker compose --env-file deploy\.env.laptop -f deploy\docker-compose.laptop.yml ps
   ```
   Pastikan `sia-mysql` dan `sia-web` berstatus **healthy**, serta `sia-cloudflared` berstatus **running**.
2. Uji dari laptop: buka `http://localhost:8080/health` → harus menampilkan `Healthy`.
3. Uji dari internet (HP / laptop lain): buka `https://<domain-anda>/login` → login dengan `SEED_ADMIN_EMAIL` dan `SEED_ADMIN_PASSWORD`.

---

## Perintah Sehari-hari

- **Mematikan server** (data database tetap aman tersimpan di Docker volume):
  ```powershell
  docker compose --env-file deploy\.env.laptop -f deploy\docker-compose.laptop.yml down
  ```
- **Menyalakan kembali server**:
  ```powershell
  docker compose --env-file deploy\.env.laptop -f deploy\docker-compose.laptop.yml up -d
  ```
- **Melihat log aplikasi jika ada kendala**:
  ```powershell
  docker compose --env-file deploy\.env.laptop -f deploy\docker-compose.laptop.yml logs -f sia-web
  ```
