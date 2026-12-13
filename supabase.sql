-- Cole este arquivo no Supabase: SQL Editor > New query > Run
-- (antes, troque SEU_HASH_AQUI, veja o passo 3 do README)

-- 1) Tabela de reservas. item_id UNIQUE impede dois nomes no mesmo item.
create table if not exists public.presentes (
  id         bigint generated always as identity primary key,
  item_id    text not null unique,
  nome       text not null check (char_length(nome) between 2 and 60),
  created_at timestamptz not null default now()
);

alter table public.presentes enable row level security;

create policy "ver presentes" on public.presentes
  for select to anon using (true);

create policy "reservar presente" on public.presentes
  for insert to anon with check (true);

-- 2) Privacidade: visitantes enxergam SÓ o item_id (nunca o nome de quem deu).
revoke select on public.presentes from anon;
grant select (item_id) on public.presentes to anon;

-- 3) Acesso do casal: um código (guardado só como hash) libera a lista completa.
create table if not exists public.admin_config (
  id        int primary key,
  code_hash text not null
);
alter table public.admin_config enable row level security;  -- sem policy = ninguém lê pela API

insert into public.admin_config values (1, 'SEU_HASH_AQUI')
  on conflict (id) do update set code_hash = excluded.code_hash;

create or replace function public.admin_lista(p_code text)
returns table(item_id text, nome text, created_at timestamptz)
language plpgsql security definer set search_path = public, extensions
as $$
begin
  if not exists (
    select 1 from public.admin_config c
    where c.id = 1 and c.code_hash = encode(digest(p_code, 'sha256'), 'hex')
  ) then
    raise exception 'codigo invalido';
  end if;
  return query select p.item_id, p.nome, p.created_at from public.presentes p order by p.created_at;
end $$;

revoke all on function public.admin_lista(text) from public;
grant execute on function public.admin_lista(text) to anon;
