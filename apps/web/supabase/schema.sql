-- T0.5/T0.6 - schema + RLS untuk etalase-app (jalankan di Supabase SQL Editor)
create extension if not exists pgcrypto;

create table if not exists public.store_settings (
  id integer primary key check (id = 1),
  store_name text not null check (char_length(store_name) between 1 and 50),
  tagline text check (tagline is null or char_length(tagline) <= 80),
  whatsapp_number text not null check (whatsapp_number ~ '^628[0-9]{7,12}$'),
  cover_url text,
  theme text not null default 'clean' check (theme in ('clean','warm','dark')),
  promo_caption text,
  updated_at timestamptz not null default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 100),
  price integer not null check (price >= 0 and price <= 999999999),
  description text check (description is null or char_length(description) <= 300),
  image_url text not null,
  is_active boolean not null default true,
  deleted_at timestamptz,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists set_products_updated_at on public.products;
create trigger set_products_updated_at before update on public.products
for each row execute function public.set_updated_at();

drop trigger if exists set_store_settings_updated_at on public.store_settings;
create trigger set_store_settings_updated_at before update on public.store_settings
for each row execute function public.set_updated_at();

insert into public.store_settings (id, store_name, tagline, whatsapp_number, theme)
values (1, 'Nama Toko', 'Tagline toko kamu', '6281234567890', 'clean')
on conflict (id) do nothing;

alter table public.products enable row level security;
alter table public.store_settings enable row level security;

create policy "Public read active products" on public.products
for select to anon, authenticated
using (is_active = true and deleted_at is null);

create policy "Admin manage products" on public.products
for all to authenticated
using (true) with check (true);

create policy "Public read settings" on public.store_settings
for select to anon, authenticated
using (true);

create policy "Admin update settings" on public.store_settings
for update to authenticated
using (true) with check (true);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values
  ('product-images', 'product-images', true, 2097152, array['image/jpeg','image/png','image/webp']),
  ('store-assets', 'store-assets', true, 2097152, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public = excluded.public, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

create policy "Public read product images" on storage.objects
for select to anon, authenticated using (bucket_id = 'product-images');
create policy "Auth upload product images" on storage.objects
for insert to authenticated with check (bucket_id = 'product-images');
create policy "Auth update product images" on storage.objects
for update to authenticated using (bucket_id = 'product-images');
create policy "Auth delete product images" on storage.objects
for delete to authenticated using (bucket_id = 'product-images');

create policy "Public read store assets" on storage.objects
for select to anon, authenticated using (bucket_id = 'store-assets');
create policy "Auth upload store assets" on storage.objects
for insert to authenticated with check (bucket_id = 'store-assets');
create policy "Auth update store assets" on storage.objects
for update to authenticated using (bucket_id = 'store-assets');
create policy "Auth delete store assets" on storage.objects
for delete to authenticated using (bucket_id = 'store-assets');
