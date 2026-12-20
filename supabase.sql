-- Confeitaria da Edvânia — rode este script no Supabase (SQL Editor > New query > Run)

-- 1) Tabela com todos os dados do app (clientes e entregas)
create table if not exists public.registros (
  colecao       text not null,
  id            text not null,
  dados         jsonb not null,
  atualizado_em timestamptz not null default now(),
  primary key (colecao, id)
);

-- 2) Lista de e-mails que podem usar o app
create table if not exists public.acesso (
  email text primary key
);

-- >>> TROQUE pelos e-mails Google de quem vai usar (sempre em letras minúsculas) <<<
insert into public.acesso (email) values
  ('seu.email@gmail.com'),
  ('email.da.mae@gmail.com')
on conflict do nothing;

-- 3) Segurança: só quem fez login com um e-mail da lista lê e salva
alter table public.registros enable row level security;
alter table public.acesso    enable row level security;

drop policy if exists "acesso_app" on public.registros;
drop policy if exists "so_autorizados" on public.registros;
create policy "so_autorizados" on public.registros
  for all to authenticated
  using      (exists (select 1 from public.acesso a where a.email = lower(auth.jwt() ->> 'email')))
  with check (exists (select 1 from public.acesso a where a.email = lower(auth.jwt() ->> 'email')));

drop policy if exists "ver_proprio_acesso" on public.acesso;
create policy "ver_proprio_acesso" on public.acesso
  for select to authenticated
  using (email = lower(auth.jwt() ->> 'email'));

-- Para incluir outra pessoa depois:
-- insert into public.acesso (email) values ('novo.email@gmail.com');
