-- Planejador de ciclo: tabelas, triggers, índices e RLS (idempotente).
create extension if not exists "pgcrypto";

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create table if not exists public.planejamentos_ciclo (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  nome text not null default '',
  sexo text not null check (sexo in ('male','female')),
  via text not null check (via in ('im','sc')),
  peso_kg numeric(6,2) not null check (peso_kg > 0 and peso_kg < 500),
  data_inicio date not null,
  sensibilidade_pct integer not null default 0 check (sensibilidade_pct between -50 and 50),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.planejamento_itens (
  id uuid primary key default gen_random_uuid(),
  planejamento_id uuid not null references public.planejamentos_ciclo(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  composto_id text not null,
  dose_mg numeric(10,2) not null check (dose_mg >= 0),
  frequencia text not null,
  semana_inicio integer not null check (semana_inicio >= 1),
  semana_fim integer not null,
  frontload boolean not null default false,
  ordem integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint semanas_validas check (semana_fim >= semana_inicio)
);

create index if not exists idx_planejamentos_user
  on public.planejamentos_ciclo (user_id, created_at desc);
create index if not exists idx_itens_planejamento
  on public.planejamento_itens (planejamento_id, ordem);
create index if not exists idx_itens_user
  on public.planejamento_itens (user_id);

drop trigger if exists trg_planejamentos_updated_at on public.planejamentos_ciclo;
create trigger trg_planejamentos_updated_at
before update on public.planejamentos_ciclo
for each row execute function public.set_updated_at();

drop trigger if exists trg_itens_updated_at on public.planejamento_itens;
create trigger trg_itens_updated_at
before update on public.planejamento_itens
for each row execute function public.set_updated_at();

alter table public.planejamentos_ciclo enable row level security;
alter table public.planejamento_itens enable row level security;

drop policy if exists "planejamentos_select_own" on public.planejamentos_ciclo;
create policy "planejamentos_select_own" on public.planejamentos_ciclo
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "planejamentos_insert_own" on public.planejamentos_ciclo;
create policy "planejamentos_insert_own" on public.planejamentos_ciclo
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "planejamentos_update_own" on public.planejamentos_ciclo;
create policy "planejamentos_update_own" on public.planejamentos_ciclo
  for update to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "planejamentos_delete_own" on public.planejamentos_ciclo;
create policy "planejamentos_delete_own" on public.planejamentos_ciclo
  for delete to authenticated using (auth.uid() = user_id);

drop policy if exists "itens_select_own" on public.planejamento_itens;
create policy "itens_select_own" on public.planejamento_itens
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "itens_insert_own" on public.planejamento_itens;
create policy "itens_insert_own" on public.planejamento_itens
  for insert to authenticated
  with check (
    auth.uid() = user_id
    and exists (
      select 1 from public.planejamentos_ciclo p
      where p.id = planejamento_id and p.user_id = auth.uid()
    )
  );

drop policy if exists "itens_update_own" on public.planejamento_itens;
create policy "itens_update_own" on public.planejamento_itens
  for update to authenticated
  using (auth.uid() = user_id)
  with check (
    auth.uid() = user_id
    and exists (
      select 1 from public.planejamentos_ciclo p
      where p.id = planejamento_id and p.user_id = auth.uid()
    )
  );

drop policy if exists "itens_delete_own" on public.planejamento_itens;
create policy "itens_delete_own" on public.planejamento_itens
  for delete to authenticated using (auth.uid() = user_id);
