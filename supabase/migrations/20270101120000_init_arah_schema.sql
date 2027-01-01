-- Arah: skema awal portofolio pribadi, watchlist, briefing, analisis, dan jurnal keputusan.
-- Nilai portofolio disimpan sebagai bigint rupiah. Tanggal kalender diinterpretasikan
-- di aplikasi dengan zona waktu Asia/Jakarta.
-- Undangan anggota tidak termasuk MVP: satu akun hanya satu portofolio.

create schema if not exists private;

revoke all on schema private from public;
grant usage on schema private to authenticated;

-- ---------------------------------------------------------------------------
-- Enum
-- ---------------------------------------------------------------------------

create type public.portfolio_role as enum ('owner');
create type public.asset_class as enum ('saham', 'reksa_dana', 'pasar_uang', 'obligasi');
create type public.briefing_slot as enum ('pagi', 'sore');
create type public.decision_action as enum ('tahan', 'beli', 'jual', 'tambah', 'kurangi');
create type public.decision_trigger as enum (
  'review_mingguan',
  'tesis_batal',
  'review_alokasi'
);
create type public.suggested_action as enum ('tahan', 'tambah', 'kurangi', 'jual');

-- ---------------------------------------------------------------------------
-- Tabel
-- ---------------------------------------------------------------------------

create table public.portfolios (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  created_by uuid not null references auth.users (id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint portfolios_name_length check (char_length(btrim(name)) between 1 and 60)
);

create table public.portfolio_members (
  portfolio_id uuid not null references public.portfolios (id) on delete cascade,
  user_id uuid not null references auth.users (id) on delete cascade,
  role public.portfolio_role not null default 'owner',
  created_at timestamptz not null default now(),
  primary key (portfolio_id, user_id),
  constraint portfolio_members_one_portfolio_per_user unique (user_id)
);

create table public.positions (
  id uuid primary key default gen_random_uuid(),
  portfolio_id uuid not null references public.portfolios (id) on delete cascade,
  asset_class public.asset_class not null,
  name text not null,
  code text,
  units numeric(24, 8) not null,
  cost_basis bigint not null,
  current_value bigint not null,
  valued_on date not null,
  note text,
  thesis text,
  thesis_break text,
  is_active boolean not null default true,
  created_by uuid not null references auth.users (id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint positions_name_length check (char_length(btrim(name)) between 1 and 80),
  constraint positions_code_length check (code is null or char_length(btrim(code)) between 1 and 32),
  constraint positions_units_positive check (units > 0),
  constraint positions_cost_basis_positive check (cost_basis > 0),
  constraint positions_current_value_positive check (current_value > 0),
  constraint positions_note_length check (note is null or char_length(note) <= 280),
  constraint positions_thesis_length check (thesis is null or char_length(thesis) <= 500),
  constraint positions_thesis_break_length check (
    thesis_break is null or char_length(thesis_break) <= 280
  ),
  constraint positions_id_portfolio_unique unique (id, portfolio_id)
);

create table public.watchlist_items (
  id uuid primary key default gen_random_uuid(),
  portfolio_id uuid not null references public.portfolios (id) on delete cascade,
  asset_class public.asset_class not null,
  name text not null,
  code text,
  note text,
  created_by uuid not null references auth.users (id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint watchlist_items_name_length check (char_length(btrim(name)) between 1 and 80),
  constraint watchlist_items_code_length check (
    code is null or char_length(btrim(code)) between 1 and 32
  ),
  constraint watchlist_items_note_length check (note is null or char_length(note) <= 280),
  constraint watchlist_items_id_portfolio_unique unique (id, portfolio_id)
);

create table public.market_quotes (
  id uuid primary key default gen_random_uuid(),
  portfolio_id uuid not null references public.portfolios (id) on delete cascade,
  position_id uuid,
  watchlist_item_id uuid,
  asset_class public.asset_class not null,
  name text not null,
  code text,
  price_text text,
  change_text text,
  source text not null,
  quoted_at timestamptz not null,
  is_delayed boolean not null default false,
  created_at timestamptz not null default now(),
  constraint market_quotes_name_length check (char_length(btrim(name)) between 1 and 80),
  constraint market_quotes_source_length check (char_length(btrim(source)) between 1 and 80),
  constraint market_quotes_one_target check (
    (position_id is not null and watchlist_item_id is null)
    or (position_id is null and watchlist_item_id is not null)
  ),
  constraint market_quotes_position_fk
    foreign key (position_id, portfolio_id)
    references public.positions (id, portfolio_id)
    on delete cascade,
  constraint market_quotes_watchlist_fk
    foreign key (watchlist_item_id, portfolio_id)
    references public.watchlist_items (id, portfolio_id)
    on delete cascade
);

create table public.briefings (
  id uuid primary key default gen_random_uuid(),
  portfolio_id uuid not null references public.portfolios (id) on delete cascade,
  briefing_date date not null,
  slot public.briefing_slot not null,
  summary text not null,
  global_context text,
  market_closed boolean not null default false,
  default_action_note text not null default
    'Tidak ada tindakan wajib. Keputusan dicatat pada review mingguan atau saat tesis batal.',
  created_at timestamptz not null default now(),
  constraint briefings_summary_length check (char_length(btrim(summary)) between 1 and 2000),
  constraint briefings_portfolio_date_slot_unique unique (portfolio_id, briefing_date, slot),
  constraint briefings_id_portfolio_unique unique (id, portfolio_id)
);

create table public.briefing_points (
  id uuid primary key default gen_random_uuid(),
  portfolio_id uuid not null references public.portfolios (id) on delete cascade,
  briefing_id uuid not null,
  body text not null,
  source text not null,
  source_updated_at timestamptz not null,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  constraint briefing_points_body_length check (char_length(btrim(body)) between 1 and 500),
  constraint briefing_points_source_length check (char_length(btrim(source)) between 1 and 80),
  constraint briefing_points_briefing_fk
    foreign key (briefing_id, portfolio_id)
    references public.briefings (id, portfolio_id)
    on delete cascade
);

create table public.position_analyses (
  id uuid primary key default gen_random_uuid(),
  portfolio_id uuid not null references public.portfolios (id) on delete cascade,
  position_id uuid not null,
  market_summary text,
  indonesia_context text,
  risk_points text[] not null default '{}',
  suggested_action public.suggested_action not null,
  thesis_break text,
  source text,
  source_updated_at timestamptz,
  analyzed_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  constraint position_analyses_risk_count check (coalesce(array_length(risk_points, 1), 0) <= 3),
  constraint position_analyses_source_pair check (
    (source is null and source_updated_at is null)
    or (source is not null and source_updated_at is not null)
  ),
  constraint position_analyses_position_fk
    foreign key (position_id, portfolio_id)
    references public.positions (id, portfolio_id)
    on delete cascade
);

create table public.decisions (
  id uuid primary key default gen_random_uuid(),
  portfolio_id uuid not null references public.portfolios (id) on delete cascade,
  position_id uuid,
  watchlist_item_id uuid,
  asset_name text not null,
  asset_class public.asset_class not null,
  decided_on date not null,
  action public.decision_action not null,
  trigger public.decision_trigger not null,
  reason text not null,
  note text,
  created_by uuid not null references auth.users (id),
  created_at timestamptz not null default now(),
  constraint decisions_asset_name_length check (char_length(btrim(asset_name)) between 1 and 80),
  constraint decisions_reason_length check (char_length(btrim(reason)) >= 10),
  constraint decisions_note_length check (note is null or char_length(note) <= 280),
  constraint decisions_position_fk
    foreign key (position_id, portfolio_id)
    references public.positions (id, portfolio_id)
    on delete set null (position_id),
  constraint decisions_watchlist_fk
    foreign key (watchlist_item_id, portfolio_id)
    references public.watchlist_items (id, portfolio_id)
    on delete set null (watchlist_item_id)
);

create table public.portfolio_snapshots (
  id uuid primary key default gen_random_uuid(),
  portfolio_id uuid not null references public.portfolios (id) on delete cascade,
  briefing_id uuid,
  total_current_value bigint not null,
  captured_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  constraint portfolio_snapshots_value_non_negative check (total_current_value >= 0),
  constraint portfolio_snapshots_briefing_fk
    foreign key (briefing_id, portfolio_id)
    references public.briefings (id, portfolio_id)
    on delete set null (briefing_id)
);

-- ---------------------------------------------------------------------------
-- Fungsi keanggotaan dan pembuatan portofolio atomik
-- ---------------------------------------------------------------------------

create function private.user_portfolio_ids()
returns setof uuid
language sql
stable
security definer
set search_path = ''
as $$
  select portfolio_id
  from public.portfolio_members
  where user_id = (select auth.uid());
$$;

create function private.create_portfolio(portfolio_name text)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  new_portfolio_id uuid;
  current_user_id uuid;
  cleaned_name text;
begin
  current_user_id := (select auth.uid());

  if current_user_id is null then
    raise exception 'Kamu harus masuk dulu';
  end if;

  cleaned_name := btrim(portfolio_name);

  if cleaned_name is null or char_length(cleaned_name) < 1 or char_length(cleaned_name) > 60 then
    raise exception 'Nama portofolio tidak valid';
  end if;

  if exists (
    select 1
    from public.portfolio_members
    where user_id = current_user_id
  ) then
    raise exception 'Kamu sudah punya portofolio';
  end if;

  insert into public.portfolios (name, created_by)
  values (cleaned_name, current_user_id)
  returning id into new_portfolio_id;

  insert into public.portfolio_members (portfolio_id, user_id, role)
  values (new_portfolio_id, current_user_id, 'owner');

  return new_portfolio_id;
end;
$$;

create function public.create_portfolio(portfolio_name text)
returns uuid
language sql
security invoker
set search_path = ''
as $$
  select private.create_portfolio(portfolio_name);
$$;

revoke execute on function private.user_portfolio_ids() from public;
revoke execute on function private.create_portfolio(text) from public;
revoke execute on function public.create_portfolio(text) from public;

grant execute on function private.user_portfolio_ids() to authenticated;
grant execute on function private.create_portfolio(text) to authenticated;
grant execute on function public.create_portfolio(text) to authenticated;

-- ---------------------------------------------------------------------------
-- RLS dan grant
-- ---------------------------------------------------------------------------

alter table public.portfolios enable row level security;
alter table public.portfolio_members enable row level security;
alter table public.positions enable row level security;
alter table public.watchlist_items enable row level security;
alter table public.market_quotes enable row level security;
alter table public.briefings enable row level security;
alter table public.briefing_points enable row level security;
alter table public.position_analyses enable row level security;
alter table public.decisions enable row level security;
alter table public.portfolio_snapshots enable row level security;

alter table public.portfolios force row level security;
alter table public.portfolio_members force row level security;
alter table public.positions force row level security;
alter table public.watchlist_items force row level security;
alter table public.market_quotes force row level security;
alter table public.briefings force row level security;
alter table public.briefing_points force row level security;
alter table public.position_analyses force row level security;
alter table public.decisions force row level security;
alter table public.portfolio_snapshots force row level security;

revoke all on table public.portfolios from anon, authenticated;
revoke all on table public.portfolio_members from anon, authenticated;
revoke all on table public.positions from anon, authenticated;
revoke all on table public.watchlist_items from anon, authenticated;
revoke all on table public.market_quotes from anon, authenticated;
revoke all on table public.briefings from anon, authenticated;
revoke all on table public.briefing_points from anon, authenticated;
revoke all on table public.position_analyses from anon, authenticated;
revoke all on table public.decisions from anon, authenticated;
revoke all on table public.portfolio_snapshots from anon, authenticated;

grant select, update on table public.portfolios to authenticated;
grant select on table public.portfolio_members to authenticated;
grant select, insert, update, delete on table public.positions to authenticated;
grant select, insert, update, delete on table public.watchlist_items to authenticated;
grant select, insert, update, delete on table public.market_quotes to authenticated;
grant select, insert, update, delete on table public.briefings to authenticated;
grant select, insert, update, delete on table public.briefing_points to authenticated;
grant select, insert, update, delete on table public.position_analyses to authenticated;
grant select, insert, delete on table public.decisions to authenticated;
grant select, insert on table public.portfolio_snapshots to authenticated;

create policy portfolios_select
on public.portfolios
for select
to authenticated
using (id in (select private.user_portfolio_ids()));

create policy portfolios_update
on public.portfolios
for update
to authenticated
using (id in (select private.user_portfolio_ids()))
with check (id in (select private.user_portfolio_ids()));

create policy portfolio_members_select
on public.portfolio_members
for select
to authenticated
using (user_id = (select auth.uid()));

create policy positions_select
on public.positions
for select
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy positions_insert
on public.positions
for insert
to authenticated
with check (
  portfolio_id in (select private.user_portfolio_ids())
  and created_by = (select auth.uid())
);

create policy positions_update
on public.positions
for update
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()))
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy positions_delete
on public.positions
for delete
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy watchlist_items_select
on public.watchlist_items
for select
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy watchlist_items_insert
on public.watchlist_items
for insert
to authenticated
with check (
  portfolio_id in (select private.user_portfolio_ids())
  and created_by = (select auth.uid())
);

create policy watchlist_items_update
on public.watchlist_items
for update
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()))
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy watchlist_items_delete
on public.watchlist_items
for delete
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy market_quotes_select
on public.market_quotes
for select
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy market_quotes_insert
on public.market_quotes
for insert
to authenticated
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy market_quotes_update
on public.market_quotes
for update
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()))
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy market_quotes_delete
on public.market_quotes
for delete
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy briefings_select
on public.briefings
for select
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy briefings_insert
on public.briefings
for insert
to authenticated
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy briefings_update
on public.briefings
for update
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()))
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy briefings_delete
on public.briefings
for delete
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy briefing_points_select
on public.briefing_points
for select
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy briefing_points_insert
on public.briefing_points
for insert
to authenticated
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy briefing_points_update
on public.briefing_points
for update
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()))
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy briefing_points_delete
on public.briefing_points
for delete
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy position_analyses_select
on public.position_analyses
for select
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy position_analyses_insert
on public.position_analyses
for insert
to authenticated
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy position_analyses_update
on public.position_analyses
for update
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()))
with check (portfolio_id in (select private.user_portfolio_ids()));

create policy position_analyses_delete
on public.position_analyses
for delete
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy decisions_select
on public.decisions
for select
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy decisions_insert
on public.decisions
for insert
to authenticated
with check (
  portfolio_id in (select private.user_portfolio_ids())
  and created_by = (select auth.uid())
);

create policy decisions_delete
on public.decisions
for delete
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy portfolio_snapshots_select
on public.portfolio_snapshots
for select
to authenticated
using (portfolio_id in (select private.user_portfolio_ids()));

create policy portfolio_snapshots_insert
on public.portfolio_snapshots
for insert
to authenticated
with check (portfolio_id in (select private.user_portfolio_ids()));

create index positions_portfolio_id_idx on public.positions (portfolio_id);
create index watchlist_items_portfolio_id_idx on public.watchlist_items (portfolio_id);
create index market_quotes_portfolio_id_idx on public.market_quotes (portfolio_id);
create index briefings_portfolio_id_idx on public.briefings (portfolio_id);
create index briefing_points_portfolio_id_idx on public.briefing_points (portfolio_id);
create index position_analyses_portfolio_id_idx on public.position_analyses (portfolio_id);
create index decisions_portfolio_id_idx on public.decisions (portfolio_id);
create index portfolio_snapshots_portfolio_id_idx on public.portfolio_snapshots (portfolio_id);
