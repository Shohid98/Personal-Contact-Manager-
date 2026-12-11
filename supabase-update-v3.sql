-- Personal Contact Manager v3 database update
-- Run this once in Supabase Dashboard > SQL Editor before using the updated app.
-- Safe for existing contacts: this only adds columns and preserves current rows.

alter table public.contacts
  add column if not exists is_favorite boolean not null default false;

alter table public.contacts
  add column if not exists alternate_phones text[] not null default '{}';

alter table public.contacts
  add column if not exists last_contacted_at timestamptz;

create index if not exists contacts_favorite_idx
  on public.contacts(owner_id, is_favorite);

create index if not exists contacts_last_contacted_idx
  on public.contacts(owner_id, last_contacted_at desc);
