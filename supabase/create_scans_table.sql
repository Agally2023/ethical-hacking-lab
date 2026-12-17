-- Run this once in the Supabase SQL editor for project rciyzoosuncncecqmqaq
-- (steve.okongo's Project) → https://supabase.com/dashboard/project/rciyzoosuncncecqmqaq/sql/new
--
-- Creates the table the dashboard (dashboard/index.html) reads and writes to.

create table if not exists public.scans (
  id bigint generated always as identity primary key,
  target text not null,
  scan_type text,
  findings text,
  raw_output text,
  notes text,
  scanned_at timestamptz not null default now()
);

create index if not exists scans_target_idx on public.scans (target);
create index if not exists scans_scanned_at_idx on public.scans (scanned_at);

alter table public.scans enable row level security;

-- The dashboard uses the anon/publishable key directly from the browser,
-- so anon needs read/write access to this table.
drop policy if exists "Allow all for anon" on public.scans;
create policy "Allow all for anon"
  on public.scans
  for all
  to anon
  using (true)
  with check (true);
