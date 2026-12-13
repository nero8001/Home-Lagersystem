-- Multiple shopping lists per household.
-- Existing shopping entries are preserved and assigned to one default list per household.
create table if not exists public.shopping_lists (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 80),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint shopping_lists_id_household_unique unique (id, household_id)
);

create unique index if not exists shopping_lists_household_name_unique
  on public.shopping_lists (household_id, lower(name));

alter table public.shopping_lists enable row level security;
drop policy if exists "Household members can manage shopping lists" on public.shopping_lists;
create policy "Household members can manage shopping lists" on public.shopping_lists
  for all using (public.is_household_member(household_id))
  with check (public.is_household_member(household_id));
grant select, insert, update, delete on public.shopping_lists to authenticated;

alter table public.shopping_list_items add column if not exists list_id uuid;

-- Create one default list for every existing household and attach legacy entries to it.
insert into public.shopping_lists (household_id, name)
select h.id, 'Einkaufsliste'
from public.households h
where not exists (
  select 1 from public.shopping_lists sl where sl.household_id = h.id
);

update public.shopping_list_items sli
set list_id = sl.id
from public.shopping_lists sl
where sli.household_id = sl.household_id
  and sli.list_id is null;

alter table public.shopping_list_items
  alter column list_id set not null;

do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'shopping_list_items_list_household_fkey'
      and conrelid = 'public.shopping_list_items'::regclass
  ) then
    alter table public.shopping_list_items
      add constraint shopping_list_items_list_household_fkey
      foreign key (list_id, household_id)
      references public.shopping_lists (id, household_id)
      on delete cascade;
  end if;
end $$;

create index if not exists shopping_list_items_list_created_idx
  on public.shopping_list_items (list_id, created_at);

do $$
begin
  alter publication supabase_realtime add table public.shopping_lists;
exception when duplicate_object then null;
end $$;
