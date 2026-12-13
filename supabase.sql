-- Cole este arquivo inteiro no Supabase: SQL Editor > New query > Run

create table if not exists public.presentes (
  id         bigint generated always as identity primary key,
  item_id    text not null unique,            -- 'unique' impede 2 pessoas no mesmo item
  nome       text not null check (char_length(nome) between 2 and 60),
  created_at timestamptz not null default now()
);

alter table public.presentes enable row level security;

-- Qualquer visitante pode ver quem deu o quê
create policy "ver presentes" on public.presentes
  for select to anon using (true);

-- Qualquer visitante pode reservar (mas não editar nem apagar)
create policy "reservar presente" on public.presentes
  for insert to anon with check (true);

-- Para desfazer uma reserva: Table Editor > presentes > apague a linha.
