-- PASO 2 (correr DESPUÉS de que el db.js nuevo esté publicado y andando).
-- Cierra la lectura pública de los datos de clientes.

-- 1) Nadie sin login puede leer la tabla pedidos (DNI, dirección, teléfono, lesión).
drop policy if exists "leer_pedidos_publico" on pedidos;

-- 2) Nadie sin login puede listar los comprobantes subidos.
--    Los links directos de cada comprobante siguen andando para el panel.
drop policy if exists "leer_comprobantes_publico" on storage.objects;
drop policy if exists "leer_comprobantes_admin" on storage.objects;
create policy "leer_comprobantes_admin"
    on storage.objects for select
    to authenticated
    using (bucket_id = 'comprobantes');
