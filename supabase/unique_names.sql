-- Twin Cups: aynı adı iki farklı oyuncu kullanamaz.
-- daily_scores.sql'den sonra SQL Editor'da çalıştırın.
-- Bir ad (büyük/küçük harf farkı gözetmeden) onu ilk alan oyuncuya kalıcı olarak ait olur.

create table if not exists public.player_names (
  name_key   text        primary key,          -- lower(ad)
  player_id  uuid        not null,
  name       text        not null,
  created_at timestamptz not null default now()
);
alter table public.player_names enable row level security;  -- kural yok: tarayıcıdan doğrudan erişilemez
revoke all on public.player_names from anon, authenticated;

-- Adı bu oyuncu için ayırır; ad boşsa ya da zaten bu oyuncununsa true, başkasınınsa false döner.
create or replace function public.claim_name(p_player uuid, p_name text)
returns boolean
language plpgsql security definer set search_path = public as $$
declare
  n text := btrim(regexp_replace(coalesce(p_name, ''), '\s+', ' ', 'g'));
  owner uuid;
begin
  if p_player is null or char_length(n) not between 2 and 16 then
    return false;
  end if;
  insert into player_names (name_key, player_id, name)
  values (lower(n), p_player, n)
  on conflict (name_key) do nothing;
  select player_id into owner from player_names where name_key = lower(n);
  return owner = p_player;
end $$;
revoke all on function public.claim_name(uuid, text) from public;
grant execute on function public.claim_name(uuid, text) to anon, authenticated;

-- Skor eklenirken de aynı kontrol: ad başkasınınsa kayıt reddedilir.
create or replace function public.daily_scores_name_guard()
returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if not public.claim_name(new.player_id, new.name) then
    raise exception 'name_taken' using errcode = 'P0001';
  end if;
  return new;
end $$;

drop trigger if exists daily_scores_name_guard on public.daily_scores;
create trigger daily_scores_name_guard
  before insert on public.daily_scores
  for each row execute function public.daily_scores_name_guard();
