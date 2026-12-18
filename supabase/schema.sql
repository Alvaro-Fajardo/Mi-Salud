-- Mi Salud: tabla de sincronización (ejecutar una vez en Supabase > SQL Editor)
-- Una fila por usuario con su copia completa (datos + fotos en base64).
-- RLS: cada usuario solo puede leer y escribir su propia fila.
-- Son datos de salud: no desactivar RLS ni compartir la clave service_role.

create table if not exists public.mi_salud_copias (
  user_id uuid primary key references auth.users (id) on delete cascade,
  datos jsonb not null,
  actualizado timestamptz not null default now()
);

alter table public.mi_salud_copias enable row level security;

drop policy if exists "mi salud leer propia copia" on public.mi_salud_copias;
create policy "mi salud leer propia copia"
  on public.mi_salud_copias for select
  using (auth.uid() = user_id);

drop policy if exists "mi salud crear propia copia" on public.mi_salud_copias;
create policy "mi salud crear propia copia"
  on public.mi_salud_copias for insert
  with check (auth.uid() = user_id);

drop policy if exists "mi salud actualizar propia copia" on public.mi_salud_copias;
create policy "mi salud actualizar propia copia"
  on public.mi_salud_copias for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "mi salud borrar propia copia" on public.mi_salud_copias;
create policy "mi salud borrar propia copia"
  on public.mi_salud_copias for delete
  using (auth.uid() = user_id);

grant select, insert, update, delete on public.mi_salud_copias to authenticated;
