# Task Plan — etalase-app (TokoLink)

Sumber: `PRD.md` (v1.1). Target: MVP v1 sesuai PRD.
Catatan repo: monorepo Turborepo + Bun, `apps/` masih kosong, `packages/` berisi `ui`, `eslint-config`, `typescript-config`. App utama dibuat di `apps/web` (Next.js App Router + Tailwind).

## Fase 0 — Setup Proyek (1 hari)
- [ ] T0.1 Buat app Next.js (App Router, TS, Tailwind) di `apps/web`; pastikan masuk workspace Bun/Turbo.
- [ ] T0.2 Hubungkan config shared: pakai `packages/typescript-config` dan `packages/eslint-config` di `apps/web`.
- [ ] T0.3 Siapkan struktur folder `apps/web` sesuai PRD (`app/`, `components/public|admin|ui`, `lib/`, `hooks/`, `types/`, `public/`, `middleware.ts`).
- [ ] T0.4 Tambah env template `.env.example` (`NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`).
- [ ] T0.5 Setup Supabase project: buat tabel `products`, `store_settings` (single row id=1), bucket `product-images` & `store-assets`.
- [ ] T0.6 Terapkan RLS & policy storage sesuai PRD (public read terbatas, write hanya authenticated).
- [ ] T0.7 Deploy kosong ke Vercel + set env; verifikasi build `bun run build` / `turbo run build` lolos.

**Selesai bila:** app jalan lokal & di Vercel, Supabase siap, env terdokumentasi.

## Fase 1 — Halaman Publik / Etalase (3–4 hari)
- [ ] T1.1 Layout root publik (`app/layout.tsx`): font (Inter/Plus Jakarta Sans), metadata dasar, favicon.
- [ ] T1.2 Buat komponen UI dasar: `Button`, `Badge`, `Skeleton`, `EmptyState` (dipakai publik & admin).
- [ ] T1.3 Implement `Header` sticky (nama toko + tombol Hubungi WA).
- [ ] T1.4 Implement `Hero` (nama toko + tagline).
- [ ] T1.5 Implement `ProductCard` (gambar, nama, harga Rp format ribuan, tombol Pesan).
- [ ] T1.6 Implement `ProductGrid` responsif (2 kolom mobile, 3–4 desktop) + `Footer`.
- [ ] T1.7 Implement `FloatingWA` button (kanan bawah, link `wa.me/<nomor>`).
- [ ] T1.8 State UI: loading skeleton, empty state "Belum ada produk", error state gagal muat.
- [ ] T1.9 Styling mobile-first sesuai token PRD (warna/spacing/radius/shadow), target layar ≥360px.

**Selesai bila:** halaman `/` tampil rapi dengan data mock/stub, responsif mobile & desktop.

## Fase 2 — Integrasi Data Publik (2–3 hari)
- [ ] T2.1 Buat Supabase client (`lib/supabase/client.ts`, `server.ts`) dan tipe `Product`, `StoreSettings` (`types/index.ts`).
- [ ] T2.2 Buat helper `formatRupiah` dan konstanta (batas file, tipe gambar) di `lib/format.ts`, `lib/constants.ts`.
- [ ] T2.3 Fetch `store_settings` dan `products` aktif (`is_active=true`, `deleted_at is null`, urut `sort_order/created_at`) untuk halaman `/`.
- [ ] T2.4 Hubungkan komponen publik ke data real; gambar pakai `next/image` + lazy-load + fallback placeholder bila URL rusak.
- [ ] T2.5 Tombol Pesan & Hubungi & Floating WA membuka WA dengan pesan otomatis: `Halo, saya mau pesan [nama produk]` (encode URL).
- [ ] T2.6 Meta tags dinamis dari settings (`title`, `description`, OG dasar).

**Selesai bila:** produk aktif dari Supabase tampil di `/`; klik pesan membuka WA dengan teks benar.

## Fase 3 — Auth & Proteksi Admin (2 hari)
- [ ] T3.1 Setup Supabase Auth (1 akun admin dibuat manual) dan konfigurasi redirect/reset password.
- [ ] T3.2 Halaman `/admin/login` (email+password), validasi, pesan error login/sesi berakhir.
- [ ] T3.3 `middleware.ts` proteksi semua `/admin/*` kecuali `/admin/login`; redirect sesuai status sesi.
- [ ] T3.4 Logout (hapus sesi + redirect `/admin/login`).
- [ ] T3.5 Fitur reset password via email Supabase (link/flow dari halaman login).

**Selesai bila:** `/admin` tidak bisa diakses tanpa login; login/logout/reset password berfungsi.

## Fase 4 — CRUD Produk Admin (3–4 hari)
- [ ] T4.1 Layout admin (`/admin/layout.tsx`) + `AdminSidebar` (Produk, Pengaturan, Link, Logout).
- [ ] T4.2 Dashboard `/admin`: tabel/grid produk (thumbnail, nama, harga, status, aksi edit/hapus/toggle).
- [ ] T4.3 Komponen `ProductForm` (nama, harga prefix Rp, deskripsi, gambar, toggle aktif) + validasi sesuai PRD.
- [ ] T4.4 Halaman tambah `/admin/produk/baru` (POST/insert Supabase).
- [ ] T4.5 Halaman edit `/admin/produk/[id]` (prefill + PATCH/update).
- [ ] T4.6 `ImageUploader` drag&drop/klik + preview; validasi tipe (JPG/PNG/WebP) & ukuran max 2MB; kompres client target <500KB sebelum upload ke Storage; simpan URL.
- [ ] T4.7 Hapus produk dengan modal konfirmasi; implementasi soft delete (`deleted_at` diisi).
- [ ] T4.8 Toggle aktif/nonaktif dari daftar; produk nonaktif hilang dari publik.
- [ ] T4.9 Toast notifikasi sukses/gagal (tambah/edit/hapus/upload/salin) + tombol "Coba lagi" saat upload gagal.
- [ ] T4.10 Penanganan edge case: field wajib, harga 0/kosong, file salah/terlalu besar, sesi expired saat aksi.

**Selesai bila:** admin bisa tambah/edit/hapus/toggle produk < 1 menit, perubahan tampil di publik setelah refresh.

## Fase 5 — Pengaturan Toko & Promosi (2–3 hari)
- [ ] T5.1 Halaman `/admin/pengaturan`: form nama toko, tagline, nomor WA (format `628...`), tema (clean/warm/dark).
- [ ] T5.2 Upload cover toko ke bucket `store-assets` (untuk OG image identitas toko).
- [ ] T5.3 Simpan/update `store_settings` (single row) + validasi nomor WA/nama/tagline.
- [ ] T5.4 Komponen `LinkBox`: tampil URL publik + tombol "Salin Link" (clipboard + toast).
- [ ] T5.5 Tombol "Bagikan ke WA" dengan teks promosi + link toko (encode URL).
- [ ] T5.6 OG/meta tags dinamis pakai settings + cover toko (`og:title`, `og:description`, `og:image`); pastikan cover tetap (bukan gambar produk).
- [ ] T5.7 (Opsional v1) route `/api/og` untuk OG image dinamis bila dibutuhkan; fallback ke `public/og-default.png`.

**Selesai bila:** admin bisa atur identitas toko, salin/bagikan link, preview share WA menampilkan identitas toko.

## Fase 6 — Polish, Keamanan, QA (2–3 hari)
- [ ] T6.1 Audit RLS: publik hanya baca `products` aktif & non-deleted serta `settings`; write hanya authenticated; storage policy sesuai.
- [ ] T6.2 Pastikan proteksi route & penanganan sesi expired (redirect login + pesan).
- [ ] T6.3 Error handling konsisten (fetch gagal, offline, gambar rusak fallback) dan tidak ada error console.
- [ ] T6.4 Aksesibilitas dasar: kontras teks, tombol min 44x44px, alt text gambar, label form.
- [ ] T6.5 Performa: kompres gambar, lazy-load, cek LCP < 2.5s di 4G (throttle).
- [ ] T6.6 QA manual sesuai checklist PRD §14.1 (publik + admin) di HP & desktop.
- [ ] T6.7 Uji perangkat/jaringan: Android Chrome, iOS Safari, Desktop Chrome/Firefox, throttle 3G.

**Selesai bila:** semua checklist PRD §14.1 lolos dan Definition of Done (§14.3) terpenuhi.

## Fase 7 — Deploy Final & Handover (1 hari)
- [ ] T7.1 Verifikasi env production Vercel (Supabase URL/keys) dan domain/link final.
- [ ] T7.2 Jalankan `lint` dan `check-types` (Turbo) serta build production; perbaiki error.
- [ ] T7.3 Deploy production Vercel + smoke test alur admin & pembeli di device nyata.
- [ ] T7.4 Pastikan OG preview tampil saat link dishare ke WA (pakai cover toko).
- [ ] T7.5 Dokumentasi singkat di README: cara setup env, Supabase, jalankan dev, deploy, akun admin.

**Selesai bila:** production live, link publik bisa dipakai, admin bisa kelola katalog mandiri.

## Dependensi & Urutan
- Fase 0 -> 1 -> 2 -> 3 -> 4 -> 5 -> 6 -> 7 (berurutan; Fase 5 bisa paralel sebagian dengan akhir Fase 4).
- Kritis: schema Supabase + RLS (Fase 0) sebelum integrasi data/auth.

## Definisi Selesai (MVP v1)
- Semua fitur Wajib v1 PRD §6.1–6.3 dan acceptance criteria §16 terpenuhi.
- Tidak ada data sensitif di repo; env hanya di `.env.local`/Vercel.
- Lolos lint/typecheck/build dan uji device nyata.
- `shortcut:` dicatat di kode hanya jika ada batasan sadar yang ditunda (sesuai mode kerja).
