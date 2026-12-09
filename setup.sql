-- Run once in Supabase: SQL Editor > New query > paste > Run
create table if not exists public.reports (
  id text primary key,
  created bigint not null,
  data jsonb not null
);
alter table public.reports enable row level security;
create policy "anyone can read"   on public.reports for select using (true);
create policy "anyone can report" on public.reports for insert with check (length(data::text) < 400000);
create policy "anyone can mark home" on public.reports for update using (true) with check (length(data::text) < 400000);
