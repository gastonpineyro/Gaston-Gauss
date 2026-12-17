-- PASO 1 (correr ANTES de publicar el cambio de db.js).
-- No cierra nada todavía: solo agrega lo que el sitio nuevo necesita.

-- 1) Función segura para renovar.html: devuelve solo lo necesario de UN pedido.
create or replace function pedido_para_renovar(p_id uuid)
returns json
language sql
security definer
set search_path = public
as $$
  select json_build_object(
    'id', id,
    'producto_id', producto_id,
    'producto_nombre', producto_nombre,
    'nombre', nombre,
    'fecha_desde', fecha_desde,
    'fecha_hasta', fecha_hasta,
    'duracion_dias', duracion_dias,
    'total', total,
    'estado', estado,
    'pago_pendiente_revision', pago_pendiente_revision
  )
  from pedidos
  where id = p_id;
$$;

revoke all on function pedido_para_renovar(uuid) from public;
grant execute on function pedido_para_renovar(uuid) to anon, authenticated;

-- 2) El panel de administración (logueado) sigue pudiendo leer todo.
drop policy if exists "leer_pedidos_admin" on pedidos;
create policy "leer_pedidos_admin"
    on pedidos for select
    to authenticated
    using (true);
