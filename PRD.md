# PRD — Web Katalog Toko Dinamis (TokoLink)

**Versi Dokumen:** 1.1
**Tanggal:** Desember 2026
**Status:** Final Draft — siap dikembangkan

---

## 1. Ringkasan Produk

**etalase-app** adalah web katalog sederhana yang memungkinkan pemilik usaha kecil menampilkan produk yang sedang dijual melalui **satu link tetap**, yang bisa dibagikan ke WhatsApp, Instagram, atau media sosial lain.

Admin dapat mengganti isi katalog kapan saja (misal hari ini jualan baju, besok jualan kue) tanpa perlu membuat link baru atau menyentuh kode. Pembeli cukup membuka link, melihat produk, lalu memesan langsung via WhatsApp.

---

## 2. Latar Belakang & Masalah

| Masalah | Dampak |
|---|---|
| Penjual kecil sering ganti produk, tapi link jualan selalu berubah | Pembeli lama tidak bisa buka ulang link yang sama |
| Update katalog di bio/IG butuh edit manual | Tidak praktis, sering lupa update |
| Bikin website toko terasa ribet & mahal | Penjual kecil tidak sanggup |
| Pembeli harus chat dulu untuk tahu harga | Menghambat konversi |
| Share link ke WA tanpa preview card | Link terlihat kosong, kurang menarik |

**Solusi:** Satu link tetap + panel admin untuk ganti produk kapan saja + preview card otomatis di WhatsApp.

---

## 3. Tujuan Produk

### Tujuan Utama
- Memberi penjual kecil **etalase online yang bisa di-update sendiri**
- Cukup **satu link** untuk semua periode jualan
- Pengalaman pembeli **cepat, jelas, mobile-first**
- Promosi via WA/IG **menarik dengan preview card otomatis**

### Tujuan Sekunder
- Menghilangkan kebutuhan chat "harga berapa?" — harga sudah terlihat
- Mendorong pemesanan lewat WhatsApp dengan pesan otomatis

### Non-Tujuan (v1)
- Sistem pembayaran online
- Keranjang belanja & checkout
- Manajemen stok
- Multi-admin / multi-toko
- Notifikasi push

---

## 4. Target Pengguna

| Persona | Deskripsi | Kebutuhan |
|---|---|---|
| **Admin / Penjual** | Pemilik usaha kecil (kue rumahan, baju, kerajinan). Melek HP, tidak paham coding | Panel admin simpel, upload gambar gampang, tombol salin link, caption siap pakai |
| **Pembeli** | Datang dari link WA/IG, mayoritas pakai HP | Halaman cepat, produk jelas, harga terbaca, tombol pesan gampang |

---

## 5. User Flow

### 5.1 Flow Admin

```
Buka /admin/login
   ↓
Login (email + password)
   ↓
Dashboard → Daftar Produk
   ↓
[+ Tambah Produk] → isi nama, harga, deskripsi, upload gambar → Simpan
   ↓
Salin Link Toko → share ke WA / IG (dengan preview card otomatis)
   ↓
(Besoknya) Login → Edit / Hapus / Toggle aktif produk
```

### 5.2 Flow Pembeli

```
Klik link toko (dari WA / IG / status)
   ↓
Lihat grid produk + harga
   ↓
Klik "Pesan" / tombol WhatsApp
   ↓
WhatsApp terbuka dengan pesan otomatis berisi nama produk
```

### 5.3 Flow Promosi

```
Admin di /admin → klik "Salin Link" atau "Bagikan ke WA"
   ↓
Link publik + teks promosi siap kirim
   ↓
Penerima klik → lihat preview card (OG image) → klik → lihat etalase
```

---

## 6. Ruang Lingkup Fitur

### 6.1 Halaman Publik (Etalase) — Wajib v1

| # | Fitur | Deskripsi | Prioritas |
|---|---|---|---|
| P1 | Header sticky | Nama toko + tombol "Hubungi" | Wajib |
| P2 | Hero / banner | Nama toko + tagline 1 baris | Wajib |
| P3 | Grid produk | 2 kolom mobile, 3–4 kolom desktop | Wajib |
| P4 | Kartu produk | Gambar, nama, harga, tombol pesan | Wajib |
| P5 | Tombol WA mengambang | Floating button kanan bawah | Wajib |
| P6 | Pesan WA otomatis | Buka WA dengan teks "Halo, saya mau pesan [nama produk]" | Wajib |
| P7 | State kosong | "Belum ada produk" rapi | Wajib |
| P8 | Loading skeleton | Placeholder saat data dimuat | Wajib |
| P9 | Footer | Nama toko, kontak, copyright | Wajib |
| P10 | Responsive mobile-first | Prioritas tampilan HP | Wajib |
| P11 | Meta tags dinamis | Title, description dari nama toko & tagline | Wajib |
| P12 | Error state | Tampilan rapi jika data gagal dimuat | Wajib |

### 6.2 Halaman Admin — Wajib v1

| # | Fitur | Deskripsi | Prioritas |
|---|---|---|---|
| A1 | Login | Email + password, 1 akun admin | Wajib |
| A2 | Proteksi rute | `/admin` tidak bisa diakses tanpa login | Wajib |
| A3 | Daftar produk | Tabel/grid: thumbnail, nama, harga, status, aksi | Wajib |
| A4 | Tambah produk | Form: nama, harga, deskripsi, gambar, toggle aktif | Wajib |
| A5 | Edit produk | Form yang sama, pre-filled | Wajib |
| A6 | Hapus produk | Dengan konfirmasi (soft delete) | Wajib |
| A7 | Upload gambar | Drag & drop atau klik, kompres otomatis | Wajib |
| A8 | Toggle aktif/nonaktif | Produk nonaktif tidak tampil di publik | Wajib |
| A9 | Kotak "Link Toko" | URL + tombol "Salin Link" | Wajib |
| A10 | Toast notifikasi | "Produk ditambahkan", "Link disalin", dll | Wajib |
| A11 | Pengaturan toko | Nama toko, tagline, nomor WA, cover toko | Wajib |
| A12 | Logout | Keluar dari sesi | Wajib |
| A13 | Reset password | Via email Supabase | Wajib |
| A14 | Cover toko | Upload 1 gambar untuk OG image preview | Wajib |
| A15 | Tombol "Bagikan ke WA" | Buka WA dengan teks promosi + link | Wajib |

### 6.3 Fitur Promosi & Berbagi

| # | Fitur | Deskripsi | Prioritas |
|---|---|---|---|
| PR1 | Tombol Salin Link | Copy URL publik ke clipboard + toast | Wajib v1 |
| PR2 | Tombol Bagikan ke WA | Buka WA dengan teks promosi + link | Wajib v1 |
| PR3 | OG meta tags | `og:title`, `og:description`, `og:image` dari pengaturan | Wajib v1 |
| PR4 | Cover toko | 1 gambar untuk OG image, konsisten (tidak ikut ganti produk) | Wajib v1 |
| PR5 | Template caption | Simpan caption promosi di pengaturan | v2 |
| PR6 | Share per produk | Link `?produk=id` + tombol share di kartu | v2 |
| PR7 | QR Code | Generate & download QR toko | v2 |
| PR8 | Short link | `tokoku.link/nama` | v2 |

> **Catatan penting:** OG image = identitas toko (cover), **bukan** gambar produk. Alasannya: WhatsApp cache metadata; kalau OG image ikut ganti tiap produk, preview lama bisa tertinggal.

### 6.4 Fitur Lanjutan — v2 (opsional)

| # | Fitur | Prioritas |
|---|---|---|
| F1 | Kategori produk | Sedang |
| F2 | Pencarian produk | Sedang |
| F3 | Urutan produk (drag & drop) | Rendah |
| F4 | Halaman detail produk | Sedang |
| F5 | Statistik kunjungan sederhana | Rendah |
| F6 | Dark mode | Rendah |
| F7 | Multi-bahasa | Rendah |

---

## 7. Spesifikasi Desain

### 7.1 Prinsip Desain
- **Mobile-first** — 80% pengunjung dari HP
- **Satu fokus per layar** — pembeli langsung lihat produk
- **Harga menonjol** — tidak perlu klik untuk tahu harga
- **Admin simpel** — maksimal 2 klik untuk tambah produk
- **Konsisten** — publik & admin pakai bahasa visual sama

### 7.2 Design Tokens

| Token | Nilai |
|---|---|
| Font utama | Inter / Plus Jakarta Sans |
| Radius | 12–16px |
| Shadow | `0 2px 8px rgba(0,0,0,0.06)` |
| Spacing | Kelipatan 4px (4, 8, 12, 16, 24, 32) |
| Background | `#FFFFFF`, abu muda `#F8FAFC` |
| Aksen | Oranye `#F97316` atau Toska `#14B8A6` |
| Teks utama | `#0F172A` |
| Teks sekunder | `#64748B` |
| Sukses | `#22C55E` |
| Error | `#EF4444` |

### 7.3 Palet Tema (3 variasi)

| Tema | Background | Aksen | Cocok untuk |
|---|---|---|---|
| Minimalis Clean | Putih + abu | Biru `#3B82F6` | Umum |
| Hangat & Ramah | Krem `#FEF9F3` | Oranye `#F97316` | Kue, makanan |
| Elegan Gelap | `#0F172A` | Emas `#D4AF37` | Fashion, premium |

### 7.4 Layout Halaman Publik

```
┌─────────────────────────────┐
│  Nama Toko        [Hubungi] │ ← Header sticky
├─────────────────────────────┤
│  Nama Toko                  │
│  Tagline singkat            │ ← Hero
├─────────────────────────────┤
│  ┌────────┐  ┌────────┐     │
│  │ Gambar │  │ Gambar │     │
│  │ Nama   │  │ Nama   │     │ ← Grid produk
│  │ Rp xx  │  │ Rp xx  │     │   (2 kolom mobile)
│  │ [Pesan]│  │ [Pesan]│     │
│  └────────┘  └────────┘     │
├─────────────────────────────┤
│  Footer                     │
└─────────────────────────────┘
                  [💬 WA] ← Floating button
```

### 7.5 Layout Halaman Admin

```
┌───────┬──────────────────────────────┐
│       │  Daftar Produk  [+ Tambah]   │
│ Side  ├──────────────────────────────┤
│ bar   │  Link Toko: tokoku.vercel... │
│       │  [Salin Link] [Bagikan WA]   │
│ Produk├──────────────────────────────┤
│ Seting│  ┌────┬──────┬─────┬────┬───┐│
│ Link  │  │IMG │Nama  │Harga│Sts │Aksi││
│       │  ├────┼──────┼─────┼────┼───┤│
│       │  │    │Kue   │85rb │Aktif│✏️🗑││
│       │  └────┴──────┴─────┴────┴───┘│
└───────┴──────────────────────────────┘
```

### 7.6 Komponen Wajib

- Button (primary, secondary, ghost, danger)
- Input (text, number dengan prefix Rp, textarea)
- Card produk
- Badge status (Aktif / Nonaktif)
- Toast notifikasi
- Modal konfirmasi (hapus)
- Empty state
- Loading skeleton
- Floating WhatsApp button
- Image uploader (drag & drop + preview)

---

## 8. Arsitektur Teknis

### 8.1 Stack Rekomendasi

| Layer | Teknologi | Alasan |
|---|---|---|
| Frontend | Next.js (App Router) + Tailwind CSS | Rapi, SEO-friendly, banyak tutorial |
| Database | Supabase (PostgreSQL) | Gratis, mudah, ada auth & storage |
| Auth | Supabase Auth | Cukup 1 akun admin |
| Storage gambar | Supabase Storage | Satu ekosistem dengan DB |
| Hosting | Vercel | Deploy 1 klik, gratis |
| State | React hooks / SWR | Cukup, tanpa library berat |
| Analytics | Vercel Analytics (opsional) | Gratis, ringan |
| Error tracking | Sentry free tier (opsional) | Pantau error production |

### 8.2 Struktur Halaman (Routes)

```
/                  → Halaman publik (etalase)
/admin/login       → Login admin
/admin             → Dashboard (daftar produk)
/admin/produk/baru → Form tambah produk
/admin/produk/:id  → Form edit produk
/admin/pengaturan  → Nama toko, tagline, nomor WA, cover
```

### 8.3 Struktur Folder Proyek

```
tokolink/
├── app/
│   ├── layout.tsx                    # Root layout + meta
│   ├── page.tsx                      # Halaman publik
│   ├── admin/
│   │   ├── layout.tsx                # Layout admin (sidebar)
│   │   ├── login/page.tsx
│   │   ├── page.tsx                  # Dashboard
│   │   ├── produk/
│   │   │   ├── baru/page.tsx
│   │   │   └── [id]/page.tsx
│   │   └── pengaturan/page.tsx
│   └── api/
│       └── og/route.tsx              # Dynamic OG image (opsional)
├── components/
│   ├── public/
│   │   ├── Header.tsx
│   │   ├── Hero.tsx
│   │   ├── ProductGrid.tsx
│   │   ├── ProductCard.tsx
│   │   ├── FloatingWA.tsx
│   │   └── Footer.tsx
│   ├── admin/
│   │   ├── AdminSidebar.tsx
│   │   ├── ProductTable.tsx
│   │   ├── ProductForm.tsx
│   │   ├── ImageUploader.tsx
│   │   ├── LinkBox.tsx
│   │   └── SettingsForm.tsx
│   └── ui/
│       ├── Button.tsx
│       ├── Input.tsx
│       ├── Badge.tsx
│       ├── Toast.tsx
│       ├── Modal.tsx
│       ├── EmptyState.tsx
│       └── Skeleton.tsx
├── lib/
│   ├── supabase/
│   │   ├── client.ts                 # Browser client
│   │   └── server.ts                 # Server client
│   ├── format.ts                     # formatRupiah(), dll
│   ├── validators.ts                 # Validasi form
│   └── constants.ts                  # Konstanta (batas ukuran, dll)
├── hooks/
│   ├── useProducts.ts
│   ├── useSettings.ts
│   └── useToast.ts
├── types/
│   └── index.ts                      # Type Product, Settings
├── public/
│   ├── favicon.ico
│   └── og-default.png
└── middleware.ts                     # Proteksi /admin
```

### 8.4 Struktur API / Endpoint

| Method | Endpoint | Fungsi | Auth |
|---|---|---|---|
| GET | `/api/products` | Ambil semua produk aktif (publik) | Tidak |
| GET | `/api/products?all=true` | Ambil semua produk (admin) | Ya |
| POST | `/api/products` | Tambah produk | Ya |
| PATCH | `/api/products/:id` | Edit produk | Ya |
| DELETE | `/api/products/:id` | Hapus produk (soft delete) | Ya |
| GET | `/api/settings` | Ambil pengaturan toko | Tidak |
| PATCH | `/api/settings` | Update pengaturan toko | Ya |
| POST | `/api/upload` | Upload gambar ke Storage | Ya |

> Sebagian bisa diakses langsung via Supabase JS SDK (tanpa API route). API route dipakai jika perlu logika server (misal upload, kompres, validasi).

### 8.5 Alur Data

```
Pembeli buka /
   → Server fetch products (is_active = true) + settings
   → Render grid produk + meta tags dari settings
   → Klik "Pesan" → buka wa.me/<nomor>?text=<pesan>

Admin buka /admin
   → Middleware cek sesi Supabase
   → Jika belum login → redirect /admin/login
   → Fetch semua produk → render tabel
   → Tambah/edit → POST/PATCH → refresh list
   → Upload gambar → kompres di client → upload ke Storage → simpan URL
```

---

## 9. Model Data

### 9.1 Tabel `products`

| Kolom | Tipe | Keterangan |
|---|---|---|
| `id` | uuid (PK) | Auto-generate |
| `name` | text | Nama produk, wajib, max 100 char |
| `price` | integer | Harga rupiah, wajib, min 0, max 999.999.999 |
| `description` | text | Deskripsi singkat, opsional, max 300 char |
| `image_url` | text | URL gambar di Storage, wajib |
| `is_active` | boolean | Default `true` |
| `deleted_at` | timestamp | Soft delete, null = aktif |
| `sort_order` | integer | Urutan tampil, default 0 |
| `created_at` | timestamp | Auto (UTC) |
| `updated_at` | timestamp | Auto (UTC) |

### 9.2 Tabel `store_settings` (single row)

| Kolom | Tipe | Keterangan |
|---|---|---|
| `id` | integer (PK) | Selalu `1` |
| `store_name` | text | Nama toko, wajib |
| `tagline` | text | Tagline singkat, max 80 char |
| `whatsapp_number` | text | Format `628xxxxxxxxxx`, wajib |
| `cover_url` | text | URL cover untuk OG image |
| `theme` | text | `clean` / `warm` / `dark` |
| `promo_caption` | text | Template caption promosi (v2) |
| `updated_at` | timestamp | Auto |

### 9.3 Storage

- Bucket: `product-images` (public read, authenticated write)
- Bucket: `store-assets` (untuk cover toko)
- Batas ukuran: **2 MB** per gambar
- Tipe diizinkan: `image/jpeg`, `image/png`, `image/webp`
- Kompres di client sebelum upload (target < 500 KB)

### 9.4 Row Level Security (RLS)

| Tabel | Policy |
|---|---|
| `products` | SELECT publik hanya `is_active = true AND deleted_at IS NULL`; ALL untuk authenticated |
| `store_settings` | SELECT publik; UPDATE hanya authenticated |
| Storage | SELECT publik; INSERT/UPDATE/DELETE hanya authenticated |

---

## 10. Autentikasi & Keamanan

| Aspek | Ketentuan |
|---|---|
| Metode login | Email + password (Supabase Auth) |
| Jumlah akun | 1 akun admin (dibuat manual di Supabase) |
| Reset password | Via email Supabase |
| Sesi | Refresh token otomatis; expired 7 hari |
| Proteksi brute force | Batas 5 percobaan gagal / 15 menit (Supabase default) |
| Proteksi rute | `middleware.ts` cek sesi untuk semua `/admin/*` kecuali `/admin/login` |
| Logout | Hapus sesi + redirect ke `/admin/login` |
| Password | Min 8 karakter, kombinasi huruf & angka |
| Env vars | `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY` (server only) |

---

## 11. Penanganan Error & Validasi

### 11.1 Validasi Input

| Field | Aturan |
|---|---|
| Nama produk | Wajib, 1–100 karakter |
| Harga | Wajib, angka bulat, 0–999.999.999 |
| Deskripsi | Opsional, max 300 karakter |
| Gambar | Wajib, JPG/PNG/WebP, max 2 MB |
| Nomor WA | Wajib, format `628xxxxxxxxxx`, 10–15 digit |
| Nama toko | Wajib, 1–50 karakter |
| Tagline | Opsional, max 80 karakter |

### 11.2 Edge Case

| Kasus | Penanganan |
|---|---|
| Upload gagal (jaringan putus) | Toast error + tombol "Coba lagi" |
| File > 2 MB | Tolak + pesan "Ukuran maksimal 2 MB" |
| Tipe file salah | Tolak + pesan "Hanya JPG, PNG, WebP" |
| Harga kosong / 0 | Validasi form, tidak bisa simpan |
| Nomor WA tidak valid | Validasi format sebelum simpan |
| Data kosong saat pertama deploy | Empty state "Belum ada produk" |
| Gambar rusak / URL invalid | Fallback placeholder abu-abu |
| Offline | Tampilkan pesan "Tidak ada koneksi" |
| Sesi expired saat di admin | Redirect ke login + pesan "Sesi berakhir" |

### 11.3 Format & Lokal

| Aspek | Ketentuan |
|---|---|
| Zona waktu | WIB (UTC+7) untuk tampilan; simpan UTC di DB |
| Format harga | `Rp 85.000` (titik pemisah ribuan) |
| Bahasa | Indonesia (v1) |
| Favicon | Wajib ada |
| Meta title | `{Nama Toko} — {Tagline}` |
| Meta description | Tagline atau deskripsi toko |

---

## 12. Legal, Backup & Privasi

| Aspek | Ketentuan |
|---|---|
| Privasi | Tidak menyimpan data pembeli; hanya nomor WA toko |
| Transaksi | Di luar sistem — disclaimer di footer "Transaksi via WhatsApp" |
| Hak cipta gambar | Admin bertanggung jawab atas gambar yang diupload |
| Backup DB | Supabase free tier: backup harian otomatis (7 hari) |
| Backup gambar | Storage Supabase (replikasi otomatis) |
| Soft delete | Produk dihapus → `deleted_at` diisi, bisa dipulihkan manual |
| Retensi | Produk terhapus disimpan 30 hari, lalu bisa dibersihkan |

---

## 13. Kebutuhan Non-Fungsional

| Aspek | Target |
|---|---|
| **Performa** | LCP < 2.5 detik di 4G; gambar lazy-load; kompres otomatis |
| **Mobile** | Optimal di layar 360px ke atas |
| **Aksesibilitas** | Kontras teks ≥ 4.5:1; tombol min 44×44px; alt text gambar |
| **Keamanan** | RLS aktif; `/admin` dilindungi; env vars tidak bocor |
| **SEO** | Meta title, description, OG tags dinamis; sitemap (opsional) |
| **Kompatibilitas** | Chrome, Safari, Firefox 2 tahun terakhir |
| **Biaya** | Rp 0 di free tier Supabase + Vercel |
| **Uptime** | Mengikuti SLA Vercel & Supabase free tier |

---

## 14. Rencana Pengujian (QA)

### 14.1 Checklist Uji Manual

**Halaman Publik:**
- [ ] Grid produk tampil 2 kolom di HP, 3–4 di desktop
- [ ] Harga terlihat tanpa klik
- [ ] Tombol "Pesan" membuka WA dengan pesan berisi nama produk
- [ ] Floating WA button muncul di kanan bawah
- [ ] Empty state tampil jika tidak ada produk aktif
- [ ] Skeleton tampil saat loading
- [ ] Error state tampil jika fetch gagal
- [ ] Meta tags & OG image benar saat di-share ke WA

**Halaman Admin:**
- [ ] `/admin` redirect ke login jika belum login
- [ ] Login berhasil → redirect ke dashboard
- [ ] Tambah produk dengan gambar < 1 menit
- [ ] Edit produk → perubahan langsung terlihat di publik
- [ ] Hapus produk → konfirmasi → soft delete
- [ ] Toggle aktif/nonaktif → produk hilang/muncul di publik
- [ ] Upload gambar > 2 MB → ditolak dengan pesan jelas
- [ ] Salin link → clipboard terisi + toast
- [ ] Bagikan ke WA → WA terbuka dengan teks + link
- [ ] Reset password → email terkirim
- [ ] Logout → redirect ke login

### 14.2 Uji Perangkat

- Android (Chrome) — device nyata
- iOS (Safari) — device nyata
- Desktop (Chrome, Firefox)
- Jaringan lambat (throttle 3G)

### 14.3 Definition of Done

Sebuah fitur dianggap selesai jika:
1. Lolos semua checklist QA terkait
2. Tampil benar di mobile & desktop
3. Tidak ada error di console
4. Sudah di-deploy ke production (Vercel)
5. Diuji di device nyata

---

## 15. Analitik & Pemantauan

| Alat | Fungsi | Prioritas |
|---|---|---|
| Vercel Analytics | Jumlah kunjungan, halaman populer | Opsional v1 |
| Sentry (free tier) | Error tracking production | Opsional v1 |
| Supabase Dashboard | Pantau kuota DB & storage | Wajib (manual) |
| Log akses admin | Catat login admin (opsional) | v2 |

---

## 16. Kriteria Penerimaan (Acceptance Criteria)

### Halaman Publik
- [ ] Produk aktif tampil dalam grid 2 kolom di HP
- [ ] Harga terlihat tanpa klik
- [ ] Tombol pesan membuka WA dengan pesan otomatis berisi nama produk
- [ ] Jika tidak ada produk aktif, tampil state kosong
- [ ] Halaman bisa dibuka < 3 detik di 4G
- [ ] Preview card (OG) muncul saat link di-share ke WA

### Halaman Admin
- [ ] `/admin` tidak bisa diakses tanpa login
- [ ] Admin bisa tambah produk dengan gambar dalam < 1 menit
- [ ] Produk nonaktif tidak muncul di halaman publik
- [ ] Tombol "Salin Link" menyalin URL publik ke clipboard
- [ ] Tombol "Bagikan ke WA" membuka WA dengan teks + link
- [ ] Hapus produk meminta konfirmasi dulu
- [ ] Perubahan produk langsung terlihat di halaman publik setelah refresh
- [ ] Reset password berfungsi via email

---

## 17. Rencana Pengembangan (Milestone)

| Fase | Durasi | Output |
|---|---|---|
| **Fase 0 — Setup** | 1 hari | Repo, Supabase project, deploy kosong ke Vercel |
| **Fase 1 — Halaman Publik** | 3–4 hari | Grid produk statis + styling mobile-first |
| **Fase 2 — Integrasi Data** | 2–3 hari | Sambung ke Supabase, data real tampil |
| **Fase 3 — Auth Admin** | 2 hari | Login + proteksi `/admin` + reset password |
| **Fase 4 — CRUD Produk** | 3–4 hari | Tambah, edit, hapus, upload gambar, validasi |
| **Fase 5 — Promosi & Pengaturan** | 2–3 hari | Link box, bagikan WA, OG tags, cover, pengaturan toko |
| **Fase 6 — Polish & QA** | 2–3 hari | Toast, empty state, skeleton, error state, uji device |
| **Fase 7 — Deploy Final** | 1 hari | Deploy production, uji akhir |

**Total estimasi:** 2–3 minggu (part-time)

---

## 18. Metrik Keberhasilan

| Metrik | Target |
|---|---|
| Waktu admin tambah produk | < 60 detik |
| Waktu muat halaman publik (4G) | < 3 detik |
| Rasio klik "Pesan via WA" | > 20% pengunjung |
| Admin bisa ganti katalog tanpa bantuan developer | 100% |
| Preview card muncul saat share ke WA | 100% |

---

## 19. Risiko & Mitigasi

| Risiko | Mitigasi |
|---|---|
| Gambar terlalu besar → lambat | Kompres di client, batas 2 MB, target < 500 KB |
| Admin lupa password | Fitur reset password via email |
| Free tier Supabase penuh | Pantau kuota; kompres gambar; hapus produk lama |
| Link admin bocor | Jangan share `/admin`; password kuat; proteksi brute force |
| Preview WA tidak update | OG image = cover toko (tetap), bukan gambar produk |
| Pembeli bingung cara pesan | Tombol WA jelas + pesan otomatis |
| Data hilang karena salah hapus | Soft delete + backup harian Supabase |

---

## 20. Di Luar Cakupan (v1)

- Pembayaran online (Midtrans, Xendit, dll)
- Keranjang belanja & checkout
- Manajemen stok & inventaris
- Multi-admin / multi-toko
- Notifikasi push / email
- Aplikasi mobile native
- Multi-bahasa

---

## 21. Lampiran

### 21.1 Prompt Desain
Prompt gabungan (publik + admin) tersedia terpisah — bisa dipakai di v0.dev, Claude, ChatGPT, Lovable, atau Bolt.new.

### 21.2 Referensi Teknologi
- Next.js App Router: https://nextjs.org/docs
- Supabase: https://supabase.com/docs
- Tailwind CSS: https://tailwindcss.com/docs
- Vercel: https://vercel.com/docs

### 21.3 Daftar Perubahan v1.0 → v1.1

| Bagian | Perubahan |
|---|---|
| 6.1 | Tambah P11 (meta dinamis), P12 (error state) |
| 6.2 | Tambah A13 (reset password), A14 (cover), A15 (bagikan WA) |
| 6.3 | Baru: Fitur Promosi & Berbagi (PR1–PR8) |
| 7.6 | Tambah Image uploader |
| 8.1 | Tambah Analytics & Error tracking |
| 8.3 | Baru: Struktur folder proyek |
| 8.4 | Baru: Struktur API / endpoint |
| 8.5 | Baru: Alur data |
| 9.1 | Tambah `deleted_at` (soft delete), batas karakter |
| 9.4 | Baru: RLS policy |
| 10 | Baru: Autentikasi & Keamanan |
| 11 | Baru: Penanganan Error & Validasi |
| 12 | Baru: Legal, Backup & Privasi |
| 14 | Baru: Rencana Pengujian + Definition of Done |
| 15 | Baru: Analitik & Pemantauan |

---

**Disetujui oleh:** _______________
**Tanggal:** _______________