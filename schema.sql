create table public.admins (user_id uuid primary key references auth.users on delete cascade);
create table public.products (
  id bigint generated always as identity primary key,
  name text not null,
  category text not null check (category in ('Parfums','Gourdes','Divers')),
  price integer not null check (price >= 0),
  description text not null default '',
  image_url text not null,
  created_at timestamptz not null default now()
);
alter table public.admins enable row level security;
alter table public.products enable row level security;
create policy "voir mon statut" on public.admins for select to authenticated using (user_id = auth.uid());
create policy "lecture publique" on public.products for select using (true);
create policy "gestion admin" on public.products for all to authenticated
  using (exists (select 1 from public.admins where user_id = auth.uid()))
  with check (exists (select 1 from public.admins where user_id = auth.uid()));
insert into storage.buckets (id, name, public) values ('produits','produits',true);
create policy "photos admin" on storage.objects for all to authenticated
  using (bucket_id = 'produits' and exists (select 1 from public.admins where user_id = auth.uid()))
  with check (bucket_id = 'produits' and exists (select 1 from public.admins where user_id = auth.uid()));
