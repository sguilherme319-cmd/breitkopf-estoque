-- ===== BANCO DE DADOS DO SISTEMA (Supabase / Postgres) =====
-- Rode este arquivo UMA vez no Supabase: menu "SQL Editor" -> New query -> cole tudo -> Run.

create table if not exists estoque     (id text primary key, data jsonb not null, updated_at timestamptz default now());
create table if not exists faturamento (id text primary key, data jsonb not null, updated_at timestamptz default now());
create table if not exists config      (id text primary key, data jsonb not null);

-- Deixa o "tempo real" ligado (um edita, o outro vê na hora)
alter publication supabase_realtime add table estoque;
alter publication supabase_realtime add table faturamento;
alter publication supabase_realtime add table config;

-- Libera o acesso do site (ferramenta interna; o link nao deve ser publico)
alter table estoque     enable row level security;
alter table faturamento enable row level security;
alter table config      enable row level security;
create policy acesso_estoque     on estoque     for all using (true) with check (true);
create policy acesso_faturamento on faturamento for all using (true) with check (true);
create policy acesso_config      on config      for all using (true) with check (true);
