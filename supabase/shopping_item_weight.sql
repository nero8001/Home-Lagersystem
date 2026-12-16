-- Optional package weight for shopping-list entries (e.g. 500 g or 1 kg).
alter table public.shopping_list_items
  add column if not exists weight text;

alter table public.shopping_list_items
  drop constraint if exists shopping_list_items_weight_length_check;
alter table public.shopping_list_items
  add constraint shopping_list_items_weight_length_check
  check (weight is null or char_length(trim(weight)) <= 40);
