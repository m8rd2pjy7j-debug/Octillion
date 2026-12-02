-- Octillion live rarity: run this once in Supabase → SQL Editor → New query → Run.
-- Stores one pick per player per prompt. Players never see each other's rows;
-- the site only reads totals through pick_counts().

create table if not exists public.picks (
  user_id    uuid not null default auth.uid() references auth.users on delete cascade,
  qkey       text not null check (char_length(qkey) between 1 and 80),
  answer     text not null check (char_length(answer) between 1 and 120),
  updated_at timestamptz not null default now(),
  primary key (user_id, qkey)
);

alter table public.picks enable row level security;

drop policy if exists "add own picks" on public.picks;
drop policy if exists "change own picks" on public.picks;
drop policy if exists "read own picks" on public.picks;
create policy "add own picks"    on public.picks for insert to authenticated with check (user_id = auth.uid());
create policy "change own picks" on public.picks for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "read own picks"   on public.picks for select to authenticated using (user_id = auth.uid());

create or replace function public.pick_counts()
returns json language sql stable security definer set search_path = public as $$
  select json_build_object(
    'players', (select count(distinct user_id) from picks),
    'counts', coalesce((
      select json_agg(json_build_object('q', qkey, 'a', answer, 'n', n))
      from (select qkey, answer, count(*) as n from picks group by qkey, answer) s
    ), '[]'::json)
  );
$$;

revoke all on function public.pick_counts() from public;
grant execute on function public.pick_counts() to anon, authenticated;
