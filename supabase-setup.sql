-- BABE STORE Supabase setup
-- 1) Run this in Supabase > SQL Editor
-- 2) Then go to Storage > New bucket > name: products > Public bucket: ON

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text,
  category text default 'etc',
  image_url text not null,
  note text,
  created_at timestamptz default now()
);

alter table public.products enable row level security;

drop policy if exists "products public read" on public.products;
create policy "products public read"
on public.products for select
to anon, authenticated
using (true);

-- MVP policy: allows adding/editing/deleting products from the static admin page.
-- Use this only while testing. For a real admin login, replace with Supabase Auth rules.
drop policy if exists "products public insert" on public.products;
create policy "products public insert"
on public.products for insert
to anon, authenticated
with check (true);

drop policy if exists "products public update" on public.products;
create policy "products public update"
on public.products for update
to anon, authenticated
using (true)
with check (true);

drop policy if exists "products public delete" on public.products;
create policy "products public delete"
on public.products for delete
to anon, authenticated
using (true);
