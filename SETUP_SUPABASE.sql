-- Jalankan script ini sekali di Supabase Dashboard > SQL Editor
create table if not exists public.kasku_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.kasku_user_data enable row level security;

create policy "User hanya bisa akses datanya sendiri"
  on public.kasku_user_data
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
