# Portal Management Ticketing RSK (Web App Mandiri + Supabase + Wablas)

Paket aplikasi web mandiri untuk operasional PT RSK Solusi Digital. Berjalan di Vercel/Netlify (gratis) dan terhubung ke database PostgreSQL Supabase—bebas dari kendala *loading* Google Apps Script maupun konflik multi-akun Google.

## Isi Paket File
1. `index.html` — Antarmuka aplikasi web lengkap (Dashboard KPI, Filter Multi-Kriteria, Form Tiket Baru, Update Teknisi, Pengaturan Wablas dengan PIN Admin, Copy WA, dan Backup CSV).
2. `api/send-wa.js` — Serverless endpoint agar pengiriman pesan ke API Wablas/Fonnte berjalan aman dari server tanpa terblokir CORS browser.
3. `vercel.json` — Konfigurasi routing deployment Vercel.
4. `schema.sql` — Skrip SQL untuk membuat 4 tabel (`master_kategori`, `master_teknisi`, `tickets`, `app_settings`).
5. `csv_supabase/` — 3 file CSV bersih hasil ekstraksi data `MANAGEMENT TICKETING RSK` (1.243 tiket valid, 19 kategori, 19 teknisi) siap impor ke Supabase.

---

## Panduan Deployment (10 Menit)

### Langkah 1: Siapkan Database di Supabase (Gratis)
1. Buka [supabase.com](https://supabase.com), daftar/login, lalu klik **New Project** (pilih region **Singapore** agar latensi tercepat dari Indonesia).
2. Setelah proyek aktif, buka menu **SQL Editor** di panel kiri > klik **New query** > salin seluruh isi file `schema.sql` > klik **Run**.
3. Impor data awal dari folder `csv_supabase/`:
   - Buka menu **Table Editor** > pilih tabel `master_kategori` > klik **Insert** > **Import data from CSV** > unggah `master_kategori.csv`.
   - Pilih tabel `master_teknisi` > **Import data from CSV** > unggah `master_teknisi.csv`.
   - Pilih tabel `tickets` > **Import data from CSV** > unggah `tickets.csv`.
4. Buka **Project Settings** (ikon roda gigi) > **API**, lalu salin:
   - **Project URL** (contoh: `https://xyzabc.supabase.co`)
   - **anon public key**

### Langkah 2: Deploy Website ke Vercel (Gratis)
1. Unggah folder `rsk_web_app` (berisi `index.html`, `vercel.json`, dan folder `api/send-wa.js`) ke repositori GitHub Anda, atau deploy langsung menggunakan Vercel CLI (`npx vercel --prod`).
2. *(Opsional)* Sebelum upload ke GitHub/Vercel, Anda dapat mengisi konstanta `PRESET_SUPABASE_URL` dan `PRESET_SUPABASE_ANON_KEY` di baris 286–287 `index.html` agar setiap teknisi yang membuka link web langsung terhubung otomatis tanpa perlu memasukkan URL/Key Supabase lagi.

### Langkah 3: Hubungkan Wablas dari Tampilan Web
1. Buka URL website Vercel Anda.
2. Klik tombol **`⚙ Wablas`** di pojok kanan atas.
3. Masukkan **Domain Server Wablas** (`https://solo.wablas.com` atau sesuai dashboard Wablas Anda), **Token API**, **ID Grup WhatsApp**, dan **PIN Admin** (`123456` — segera ubah di kolom *Ubah PIN Baru*), lalu klik **Simpan & Tes Kirim WA**.
