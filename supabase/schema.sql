-- Horario Met: un registro por usuario con todo su estado (carrera, materias vistas, oferta, plan).
create table if not exists public.estados (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.estados enable row level security;

-- Cada usuario solo puede ver y modificar su propia fila.
drop policy if exists "leer lo propio" on public.estados;
create policy "leer lo propio" on public.estados
  for select to authenticated using ((select auth.uid()) = user_id);

drop policy if exists "crear lo propio" on public.estados;
create policy "crear lo propio" on public.estados
  for insert to authenticated with check ((select auth.uid()) = user_id);

drop policy if exists "actualizar lo propio" on public.estados;
create policy "actualizar lo propio" on public.estados
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

drop policy if exists "borrar lo propio" on public.estados;
create policy "borrar lo propio" on public.estados
  for delete to authenticated using ((select auth.uid()) = user_id);
