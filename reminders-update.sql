-- Run this once in Supabase SQL Editor to enable cloud reminder sync.
create table if not exists public.follow_up_reminders (
  id uuid primary key,
  owner_id uuid not null references auth.users(id) on delete cascade,
  factory_id uuid references public.factories(id) on delete set null,
  contact_id uuid references public.contacts(id) on delete set null,
  reminder_at timestamptz not null,
  purpose text not null default '',
  status text not null default 'pending' check (status in ('pending','completed')),
  completed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.follow_up_reminders enable row level security;
drop policy if exists "Owner manages own reminders" on public.follow_up_reminders;
create policy "Owner manages own reminders" on public.follow_up_reminders
  for all using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
create index if not exists follow_up_reminders_owner_time_idx
  on public.follow_up_reminders(owner_id, reminder_at);
