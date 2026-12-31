# Setup Supabase (T0.5/T0.6)

1. Buat project di Supabase, lalu buka SQL Editor.
2. Jalankan `apps/web/supabase/schema.sql`.
3. Buat 1 akun admin manual: Authentication > Users > Add user (email+password).
4. Ambil Project URL + anon key + service_role key dari Project Settings > API.
5. Salin `apps/web/.env.example` ke `apps/web/.env.local` lalu isi nilainya.

Catatan:
- `products` dan `store_settings` memakai RLS sesuai PRD.
- Bucket `product-images` dan `store-assets` publik-read, write hanya authenticated.
- Soft delete: produk yang dihapus diset `deleted_at`; bersihkan data >30 hari manual/berkala (PRD §12).
