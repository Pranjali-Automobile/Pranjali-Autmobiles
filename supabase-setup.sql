-- Pranjali Automobiles Parts Portal
-- Run this entire script in Supabase Dashboard > SQL Editor.

create table if not exists public.parts_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('manager')),
  created_at timestamptz not null default now()
);

create table if not exists public.parts_catalogue (
  part_number text primary key,
  name text not null,
  category text,
  brand text,
  price numeric(12,2) not null check (price >= 0),
  description text,
  vehicle_fitment text,
  is_published boolean not null default true,
  updated_at timestamptz not null default now()
);

create index if not exists parts_catalogue_name_idx on public.parts_catalogue using gin (to_tsvector('simple', coalesce(name,'') || ' ' || coalesce(part_number,'') || ' ' || coalesce(brand,'')));

create table if not exists public.parts_requirements (
  id bigint generated always as identity primary key,
  reference_no text not null unique,
  customer_name text not null,
  phone text not null,
  email text,
  vehicle_registration text not null,
  vehicle_make text,
  vehicle_model text,
  notes text,
  requested_items jsonb not null,
  status text not null default 'Pending review',
  created_at timestamptz not null default now()
);

create or replace function public.is_parts_manager()
returns boolean language sql stable security definer set search_path = public
as $$ select exists (select 1 from public.parts_profiles p where p.user_id = auth.uid() and p.role = 'manager'); $$;

alter table public.parts_profiles enable row level security;
alter table public.parts_catalogue enable row level security;
alter table public.parts_requirements enable row level security;

-- A signed-in user can only read their own profile. No client-side self-registration or role changes.
drop policy if exists "Managers can read own profile" on public.parts_profiles;
create policy "Managers can read own profile" on public.parts_profiles for select to authenticated using (user_id = auth.uid());

-- Visitors can only read published catalogue rows. Only authenticated managers can manage all rows.
drop policy if exists "Public reads published parts" on public.parts_catalogue;
create policy "Public reads published parts" on public.parts_catalogue for select to anon, authenticated using (is_published = true or public.is_parts_manager());
drop policy if exists "Managers insert parts" on public.parts_catalogue;
create policy "Managers insert parts" on public.parts_catalogue for insert to authenticated with check (public.is_parts_manager());
drop policy if exists "Managers update parts" on public.parts_catalogue;
create policy "Managers update parts" on public.parts_catalogue for update to authenticated using (public.is_parts_manager()) with check (public.is_parts_manager());
drop policy if exists "Managers delete parts" on public.parts_catalogue;
create policy "Managers delete parts" on public.parts_catalogue for delete to authenticated using (public.is_parts_manager());

-- Anyone can submit a parts enquiry; only a manager can read enquiries.
drop policy if exists "Public submits parts requirements" on public.parts_requirements;
create policy "Public submits parts requirements" on public.parts_requirements for insert to anon, authenticated with check (true);
drop policy if exists "Managers read parts requirements" on public.parts_requirements;
create policy "Managers read parts requirements" on public.parts_requirements for select to authenticated using (public.is_parts_manager());

revoke all on public.parts_profiles from anon, authenticated;
grant select on public.parts_profiles to authenticated;
revoke all on public.parts_catalogue from anon, authenticated;
grant select on public.parts_catalogue to anon, authenticated;
grant insert, update, delete on public.parts_catalogue to authenticated;
revoke all on public.parts_requirements from anon, authenticated;
grant insert on public.parts_requirements to anon, authenticated;
grant select on public.parts_requirements to authenticated;
grant usage, select on sequence public.parts_requirements_id_seq to anon, authenticated;

-- IMPORTANT: Create the manager account in Authentication > Users first.
-- Then run this statement with that user's actual UUID:
-- insert into public.parts_profiles (user_id, role) values ('PASTE-AUTH-USER-UUID-HERE', 'manager');
