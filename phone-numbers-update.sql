-- Multiple phone numbers already use contacts.alternate_phones (text[]).
-- This update is safe to run on an existing database and does not delete contact data.
alter table public.contacts
  add column if not exists alternate_phones text[] not null default '{}';
