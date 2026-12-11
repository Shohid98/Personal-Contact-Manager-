-- Personal Contact Manager: Supabase SQL setup
-- STEP 1: Create your owner account in Supabase Authentication > Users.
-- Owner UUID is already configured below: 184b1412-b38a-4c02-bd1a-9b7da6a24f0b.
-- STEP 3: Run this complete script in Supabase SQL Editor.
-- IMPORTANT: Never use the service_role key in index.html.

create extension if not exists pgcrypto;

create table if not exists public.factories (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null,
  name text not null,
  location text default '',
  notes text default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  archived_at timestamptz
);

create table if not exists public.contacts (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null,
  factory_id uuid not null references public.factories(id) on delete cascade,
  name text not null,
  phone text not null,
  designation text default '',
  email text default '',
  notes text default '',
  is_favorite boolean not null default false,
  alternate_phones text[] not null default '{}',
  last_contacted_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  archived_at timestamptz
);

alter table public.contacts add column if not exists is_favorite boolean not null default false;
alter table public.contacts add column if not exists alternate_phones text[] not null default '{}';
alter table public.contacts add column if not exists last_contacted_at timestamptz;

create index if not exists factories_owner_idx on public.factories(owner_id);
create index if not exists contacts_owner_idx on public.contacts(owner_id);
create index if not exists contacts_factory_idx on public.contacts(factory_id);
create index if not exists contacts_phone_idx on public.contacts(phone);

-- Saved designation dropdown options (owner-managed)
create table if not exists public.designation_options (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null,
  name text not null,
  created_at timestamptz not null default now(),
  unique(owner_id, name)
);
create index if not exists designation_options_owner_idx on public.designation_options(owner_id);
alter table public.designation_options enable row level security;
drop policy if exists "owner_only_designations" on public.designation_options;
create policy "owner_only_designations" on public.designation_options
for all to authenticated
using (auth.uid() = '184b1412-b38a-4c02-bd1a-9b7da6a24f0b'::uuid and owner_id = auth.uid())
with check (auth.uid() = '184b1412-b38a-4c02-bd1a-9b7da6a24f0b'::uuid and owner_id = auth.uid());


alter table public.factories enable row level security;
alter table public.contacts enable row level security;

-- Both policies are already restricted to the configured owner UUID.
drop policy if exists "owner_only_factories" on public.factories;
create policy "owner_only_factories" on public.factories
for all to authenticated
using (auth.uid() = '184b1412-b38a-4c02-bd1a-9b7da6a24f0b'::uuid and owner_id = auth.uid())
with check (auth.uid() = '184b1412-b38a-4c02-bd1a-9b7da6a24f0b'::uuid and owner_id = auth.uid());

drop policy if exists "owner_only_contacts" on public.contacts;
create policy "owner_only_contacts" on public.contacts
for all to authenticated
using (auth.uid() = '184b1412-b38a-4c02-bd1a-9b7da6a24f0b'::uuid and owner_id = auth.uid())
with check (
  auth.uid() = '184b1412-b38a-4c02-bd1a-9b7da6a24f0b'::uuid
  and owner_id = auth.uid()
  and exists (
    select 1 from public.factories f
    where f.id = factory_id and f.owner_id = auth.uid()
  )
);

-- Optional updated_at trigger
create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end;
$$;
drop trigger if exists factories_updated_at on public.factories;
create trigger factories_updated_at before update on public.factories
for each row execute function public.set_updated_at();
drop trigger if exists contacts_updated_at on public.contacts;
create trigger contacts_updated_at before update on public.contacts
for each row execute function public.set_updated_at();
