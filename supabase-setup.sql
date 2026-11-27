-- Karen's Cookbook: run this once in Supabase -> SQL Editor -> New query -> Run.
-- One row per recipe per person. Row Level Security means each person
-- can only ever see and change their own recipes.

create table if not exists public.recipes (
  user_id    uuid    not null default auth.uid() references auth.users on delete cascade,
  local_id   text    not null,
  data       jsonb   not null default '{}',
  deleted    boolean not null default false,
  updated_ms bigint  not null default 0,
  primary key (user_id, local_id)
);

alter table public.recipes enable row level security;

drop policy if exists "own recipes" on public.recipes;
create policy "own recipes" on public.recipes
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());
