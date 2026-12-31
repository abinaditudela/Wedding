-- Pegar en Supabase > SQL Editor > Run
create table public.deseos (
  id bigint generated always as identity primary key,
  nombre text not null check (char_length(nombre) between 1 and 60),
  mensaje text not null check (char_length(mensaje) between 1 and 500),
  creado timestamptz not null default now()
);
alter table public.deseos enable row level security;
grant select, insert on public.deseos to anon;
create policy "ver deseos" on public.deseos for select to anon using (true);
create policy "enviar deseos" on public.deseos for insert to anon with check (true);
