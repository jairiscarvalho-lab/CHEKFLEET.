create table if not exists public.checkfleet_data (id text primary key,data jsonb not null default '{}'::jsonb,updated_at timestamptz not null default now());
alter table public.checkfleet_data enable row level security;
drop policy if exists checkfleet_data_read on public.checkfleet_data;
drop policy if exists checkfleet_data_insert on public.checkfleet_data;
drop policy if exists checkfleet_data_update on public.checkfleet_data;
create policy checkfleet_data_read on public.checkfleet_data for select using (true);
create policy checkfleet_data_insert on public.checkfleet_data for insert with check (true);
create policy checkfleet_data_update on public.checkfleet_data for update using (true) with check (true);
insert into public.checkfleet_data(id,data) values ('shared_data','{}'::jsonb) on conflict(id) do nothing;
