-- Twin Cups: günlük meydan okuma sıralaması
-- Supabase panelinde SQL Editor > New query içine yapıştırıp Run'a basın.

create table if not exists public.daily_scores (
  day        date        not null,
  player_id  uuid        not null,
  name       text        not null check (char_length(name) between 2 and 16),
  hits       smallint    not null check (hits between 0 and 10),
  ms         integer     not null check (ms between 1500 and 3600000),
  created_at timestamptz not null default now(),
  primary key (day, player_id)            -- oyuncu başına günde tek sonuç
);

create index if not exists daily_scores_rank on public.daily_scores (day, hits desc, ms);

alter table public.daily_scores enable row level security;

-- Herkes okuyabilir, sadece bugünün (saat farkı için ±1 gün) sonucu eklenebilir.
-- Güncelleme ve silme yok.
drop policy if exists "herkes okur" on public.daily_scores;
create policy "herkes okur" on public.daily_scores
  for select to anon, authenticated using (true);

drop policy if exists "bugun icin ekler" on public.daily_scores;
create policy "bugun icin ekler" on public.daily_scores
  for insert to anon, authenticated
  with check (day between current_date - 1 and current_date + 1);

grant select, insert on public.daily_scores to anon, authenticated;
