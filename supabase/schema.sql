-- Acervo: estrutura inicial para sincronização segura com Supabase.
-- Execute no SQL Editor do seu projeto Supabase.
create extension if not exists pgcrypto;

create table if not exists public.acervo_items (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint acervo_items_data_is_object check (jsonb_typeof(data) = 'object')
);

create index if not exists acervo_items_user_updated_idx
  on public.acervo_items (user_id, updated_at desc);

alter table public.acervo_items enable row level security;

drop policy if exists "Users can read their own Acervo items" on public.acervo_items;
create policy "Users can read their own Acervo items"
  on public.acervo_items for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own Acervo items" on public.acervo_items;
create policy "Users can insert their own Acervo items"
  on public.acervo_items for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own Acervo items" on public.acervo_items;
create policy "Users can update their own Acervo items"
  on public.acervo_items for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own Acervo items" on public.acervo_items;
create policy "Users can delete their own Acervo items"
  on public.acervo_items for delete
  using (auth.uid() = user_id);

create table if not exists public.acervo_preferences (
  user_id uuid primary key references auth.users(id) on delete cascade,
  goal integer not null default 12 check (goal between 1 and 500),
  updated_at timestamptz not null default now()
);

alter table public.acervo_preferences enable row level security;

drop policy if exists "Users can read their own Acervo preferences" on public.acervo_preferences;
create policy "Users can read their own Acervo preferences"
  on public.acervo_preferences for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own Acervo preferences" on public.acervo_preferences;
create policy "Users can insert their own Acervo preferences"
  on public.acervo_preferences for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own Acervo preferences" on public.acervo_preferences;
create policy "Users can update their own Acervo preferences"
  on public.acervo_preferences for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
