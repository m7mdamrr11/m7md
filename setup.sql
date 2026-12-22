create table if not exists public.m7md_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.m7md_data enable row level security;
create policy "own data only" on public.m7md_data
  for all to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
grant select, insert, update on public.m7md_data to authenticated;
