-- v0.8.3: Einkaufsliste mit Barcode- und Produktmetadaten
-- Einmal im SQL Editor des bestehenden Home-Lagersystem-Supabase-Projekts ausführen.
alter table public.shopping_list_items
  add column if not exists barcode text,
  add column if not exists description text,
  add column if not exists notes text,
  add column if not exists pzn text;

alter table public.inventory_items
  add column if not exists pzn text;

alter table public.household_products
  add column if not exists pzn text,
  add column if not exists notes text;
