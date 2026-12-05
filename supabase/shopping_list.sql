-- v0.8.0: Einkaufsliste pro Haushalt
-- Einmal im SQL Editor des bestehenden Home-Lagersystem-Supabase-Projekts ausführen.
create table if not exists public.shopping_list_items (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 200),
  quantity numeric not null default 1 check (quantity > 0),
  unit text not null default 'Stück',
  location text,
  completed boolean not null default false,
  inventory_item_id uuid references public.inventory_items(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists shopping_list_household_created_idx on public.shopping_list_items(household_id, created_at);
alter table public.shopping_list_items enable row level security;
drop policy if exists "Household members can manage shopping list" on public.shopping_list_items;
create policy "Household members can manage shopping list" on public.shopping_list_items
  for all using (public.is_household_member(household_id))
  with check (public.is_household_member(household_id));
grant select, insert, update, delete on public.shopping_list_items to authenticated;
-- Enable realtime updates across devices if not already enabled.
do $$ begin
  alter publication supabase_realtime add table public.shopping_list_items;
exception when duplicate_object then null;
end $$;


-- v0.8.1: Standardeinkaufsmenge je Lagerartikel (sichere Ergänzung bestehender Tabelle)
alter table public.inventory_items
  add column if not exists standard_purchase_quantity numeric not null default 1
  check (standard_purchase_quantity > 0);
