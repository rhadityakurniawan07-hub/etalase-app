# Task Sekarang — Fase 0 Fondasi Web (ikut PRD)

Sumber: `PRD.md` v1.1 §8–12. Scope: `apps/web` (Next.js + Supabase). `apps/api` (Nest) di luar PRD, tidak dipakai untuk MVP.

## A. Rapikan Fondasi Kode (`apps/web`)
- [ ] A1. Kunci keputusan scope: backend = Next.js Route Handler/middleware + Supabase (bukan Nest terpisah). Jangan pakai/hapus `apps/api` dulu.
- [ ] A2. Pastikan `apps/web` hijau: jalankan `lint`, `check-types`, `build`. Bereskan script `check-types` (`next typegen && tsc --noEmit`) agar kompatibel dengan env/versi TS-Next saat ini.
- [ ] A3. Tambah `apps/web/middleware.ts`: proteksi semua `/admin/*` kecuali `/admin/login`; redirect ke login jika belum ada sesi valid (PRD §8.3/§10).
- [ ] A4. Lengkapi aset dasar: favicon app (`apps/web/app/favicon.ico` atau setara), `apps/web/public/og-default.png`, dan placeholder/fallback untuk gambar produk rusak.
- [ ] A5. Buat `apps/web/.env.local` dari `.env.example` (lokal saja, jangan commit) dengan `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`.

## B. Setup Supabase (PRD §9–10)
- [ ] B1. Buat tabel `products` + constraint: `id` uuid PK, `name` text wajib 1–100, `price` int wajib 0–999999999, `description` text opsional <=300, `image_url` text wajib, `is_active` bool default true, `deleted_at` timestamptz null, `sort_order` int default 0, `created_at`/`updated_at` timestamptz.
- [ ] B2. Buat tabel `store_settings` single-row + constraint: `id` int PK (=1), `store_name` wajib 1–50, `tagline` <=80, `whatsapp_number` wajib format `628...` (10–15 digit), `cover_url`, `theme` (`clean`/`warm`/`dark`), `promo_caption`, `updated_at`.
- [ ] B3. Buat bucket Storage `product-images` dan `store-assets`; batas 2MB; tipe `image/jpeg`, `image/png`, `image/webp`.
- [ ] B4. Terapkan RLS: `products` SELECT publik hanya `is_active=true AND deleted_at IS NULL`, ALL hanya authenticated; `store_settings` SELECT publik, UPDATE hanya authenticated; Storage read publik, write authenticated.
- [ ] B5. Seed 1 row default `store_settings` (`id=1`) dan buat 1 akun admin manual di Supabase Auth.
- [ ] B6. Tetapkan kebijakan retensi soft-delete 30 hari (cleanup manual/job nanti) sesuai PRD §12.

## C. Verifikasi & Sinkron Plan
- [ ] C1. Cek lokal: `bun run dev` (`apps/web`) jalan; env Supabase terbaca.
- [ ] C2. Deploy kosong ke Vercel + set env production (Supabase URL/keys).
- [ ] C3. Update `docs/plans/etalase-app-task-plan.md`: tandai T0.1–T0.4 yang sudah ada, dan catat gap (favicon/og-default/fallback, constraint schema, seed settings/admin, retensi soft-delete, validasi password §11.1).

## Urutan
- A1 -> (A2, A3, A4 paralel) -> B1-B5 (butuh akses Supabase) -> A5/C1 -> C2 -> C3.
- Setelah selesai: lanjut Fase 1 (UI publik `/`).

## Definisi Selesai
- `apps/web` lint/typecheck/build lulus.
- Middleware admin aktif; aset dasar & env template/local siap.
- Supabase schema, bucket, RLS, seed settings, dan akun admin siap.
