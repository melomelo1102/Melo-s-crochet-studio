-- Crochet Studio: optional Supabase database foundation
-- No AI or pattern-translation tables are included.

create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  category text not null default 'Amigurumi',
  current_round integer not null default 0,
  total_rounds integer not null default 10,
  hook_size text,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.tutorials (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  source_url text,
  category text not null default 'Amigurumi',
  notes text,
  created_at timestamptz not null default now()
);

alter table public.projects enable row level security;
alter table public.tutorials enable row level security;

create policy "Users manage own projects" on public.projects
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own tutorials" on public.tutorials
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
