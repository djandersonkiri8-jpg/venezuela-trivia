-- Mi Venezuela Trivia · Supabase inicial
-- Ejecutar una sola vez en Supabase > SQL Editor.
-- No almacenar contraseñas en estas tablas: la autenticación la gestiona Supabase Auth.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text not null check (char_length(trim(username)) between 1 and 18),
  avatar text not null default '😎',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create unique index if not exists profiles_username_lower_unique
  on public.profiles (lower(username));

create table if not exists public.player_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  games integer not null default 0 check (games >= 0),
  points bigint not null default 0 check (points >= 0),
  correct_answers integer not null default 0 check (correct_answers >= 0),
  total_questions integer not null default 0 check (total_questions >= 0),
  best_score integer not null default 0 check (best_score >= 0),
  updated_at timestamptz not null default now()
);

create table if not exists public.answered_questions (
  user_id uuid not null references auth.users(id) on delete cascade,
  question_key text not null,
  answered_at timestamptz not null default now(),
  primary key (user_id, question_key)
);

create table if not exists public.card_inventory (
  user_id uuid not null references auth.users(id) on delete cascade,
  card_id text not null,
  copies integer not null default 1 check (copies > 0),
  updated_at timestamptz not null default now(),
  primary key (user_id, card_id)
);

create table if not exists public.pack_inventory (
  user_id uuid primary key references auth.users(id) on delete cascade,
  quantity integer not null default 0 check (quantity >= 0),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.player_progress enable row level security;
alter table public.answered_questions enable row level security;
alter table public.card_inventory enable row level security;
alter table public.pack_inventory enable row level security;

drop policy if exists "Players manage own profile" on public.profiles;
create policy "Players manage own profile"
  on public.profiles for all
  to authenticated
  using (auth.uid() = id)
  with check (auth.uid() = id);

drop policy if exists "Players manage own progress" on public.player_progress;
create policy "Players manage own progress"
  on public.player_progress for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Players manage own answered questions" on public.answered_questions;
create policy "Players manage own answered questions"
  on public.answered_questions for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Players manage own cards" on public.card_inventory;
create policy "Players manage own cards"
  on public.card_inventory for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Players manage own packs" on public.pack_inventory;
create policy "Players manage own packs"
  on public.pack_inventory for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
