-- ============================================================================
-- REPORTE SQL - CHALLENGER SISTEMA VENTAS
-- ============================================================================

-- ============================================================================
-- 🔹 NIVEL 1 — CONSULTAS BÁSICAS
-- ============================================================================

-- 1. Mostrar todos los clientes registrados
SELECT * FROM clientes;

-- 2. Mostrar todos los productos disponibles
SELECT * FROM productos;

-- 3. Mostrar todas las ventas realizadas
SELECT * FROM ventas;

-- 4. Mostrar solo el nombre y email de los clientes
SELECT nombre, email 
FROM clientes;

-- 5. Mostrar solo el nombre y precio de los productos
SELECT nombre, precio 
FROM productos;


-- ============================================================================
-- 🔹 NIVEL 2 — FILTROS Y ORDEN
-- ============================================================================

-- 6. Mostrar los productos cuyo precio sea mayor a 50000
SELECT * FROM productos 
WHERE precio > 50000;

-- 7. Ventas realizadas en la fecha 2026-04-02
SELECT * FROM ventas 
WHERE fecha = '2026-04-02';

-- 8. Mostrar los productos ordenados de mayor a menor precio
SELECT * FROM productos 
ORDER BY precio DESC;

-- 9. Mostrar los clientes ordenados alfabéticamente por nombre
SELECT * FROM clientes 
ORDER BY nombre ASC;

-- 10. Mostrar los detalles de venta cuya cantidad sea mayor o igual a 2
SELECT * FROM detalle_venta 
WHERE cantidad >= 2;


-- ============================================================================
-- 🔹 NIVEL 3 — AGREGACIONES
-- ============================================================================

-- 11. ¿Cuántos clientes existen en total?
SELECT COUNT(*) AS total_clientes 
FROM clientes;

-- 12. ¿Cuántos productos existen en total?
SELECT COUNT(*) AS total_productos 
FROM productos;

-- 13. ¿Cuántas ventas existen en total?
SELECT COUNT(*) AS total_ventas 
FROM ventas;

-- 14. ¿Cuál es el precio promedio de los productos?
SELECT AVG(precio) AS precio_promedio 
FROM productos;

-- 15. ¿Cuál es la suma total de precios de todos los productos?
SELECT SUM(precio) AS suma_total_precios 
FROM productos;


-- ============================================================================
-- 🔹 NIVEL 4 — JOIN
-- ============================================================================

-- 16. Mostrar cada venta con: nombre del cliente y fecha de la venta
SELECT v.id_venta, c.nombre AS nombre_cliente, v.fecha
FROM ventas v
JOIN clientes c ON v.id_cliente = c.id_cliente;

-- 17. Mostrar el detalle de ventas con: id de la venta, nombre del producto y cantidad
SELECT dv.id_venta, p.nombre AS nombre_producto, dv.cantidad
FROM detalle_venta dv
JOIN productos p ON dv.id_producto = p.id_producto;

-- 18. Mostrar: nombre del cliente, id de la venta y fecha
SELECT c.nombre AS nombre_cliente, v.id_venta, v.fecha
FROM ventas v
JOIN clientes c ON v.id_cliente = c.id_cliente;

-- 19. Mostrar: nombre del producto, cantidad vendida e id de la venta
SELECT p.nombre AS nombre_producto, dv.cantidad AS cantidad_vendida, dv.id_venta
FROM detalle_venta dv
JOIN productos p ON dv.id_producto = p.id_producto;


-- ============================================================================
-- 🔹 NIVEL 5 — GROUP BY + HAVING
-- ============================================================================

-- 20. Mostrar cuántas ventas ha realizado cada cliente
SELECT c.nombre AS nombre_cliente, COUNT(v.id_venta) AS cantidad_ventas
FROM clientes c
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.nombre;

-- 21. Mostrar solo los clientes que han realizado más de una venta
SELECT c.nombre AS nombre_cliente, COUNT(v.id_venta) AS cantidad_ventas
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.nombre
HAVING COUNT(v.id_venta) > 1;

-- 22. Mostrar cuántas veces aparece cada producto en detalle_venta
SELECT p.nombre AS nombre_producto, COUNT(dv.id_detalle) AS apariciones_en_detalle
FROM productos p
LEFT JOIN detalle_venta dv ON p.id_producto = dv.id_producto
GROUP BY p.id_producto, p.nombre;

-- 23. Mostrar solo los productos que aparecen más de una vez en el detalle de ventas
SELECT p.nombre AS nombre_producto, COUNT(dv.id_detalle) AS apariciones_en_detalle
FROM productos p
JOIN detalle_venta dv ON p.id_producto = dv.id_producto
GROUP BY p.id_producto, p.nombre
HAVING COUNT(dv.id_detalle) > 1;

-- 24. Mostrar las ventas que tienen más de un producto asociado
SELECT id_venta, COUNT(id_producto) AS tipos_de_productos
FROM detalle_venta
GROUP BY id_venta
HAVING COUNT(id_producto) > 1;

-- 25. Mostrar los clientes cuya suma total de unidades compradas sea mayor a 2
SELECT c.nombre AS nombre_cliente, SUM(dv.cantidad) AS total_unidades_compradas
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
JOIN detalle_venta dv ON v.id_venta = dv.id_venta
GROUP BY c.id_cliente, c.nombre
HAVING SUM(dv.cantidad) > 2;


-- ============================================================================
-- 🔹 NIVEL 6 — CONSULTA TRAMPA
-- ============================================================================

-- 26. Crear una consulta correctamente escrita que no devuelva resultados.
SELECT * FROM productos 
WHERE precio < 0;

/* EXPLICACIÓN DE LA CONSULTA TRAMPA:
La consulta está sintácticamente bien estructurada, pero devuelve 0 filas debido 
a la restricción (CHECK constraint) definida en la creación de la tabla 'productos' 
(precio > 0). Al validar que ningún producto puede tener un precio menor o igual 
a cero, la condición del WHERE jamás será verdadera con los datos actuales o futuros.
*/


-- ============================================================================
-- 🚀 BONUS — CONSULTAS EXTRA DE NEGOCIO (Opcional para sumarle puntos al grupo)
-- ============================================================================

-- B1. El producto más caro registrado
SELECT * FROM productos 
ORDER BY precio DESC 
LIMIT 1;

-- B2. El cliente que ha realizado más compras
SELECT c.nombre, COUNT(v.id_venta) AS total_ventas
FROM clientes c
JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.nombre
ORDER BY total_ventas DESC
LIMIT 1;

-- B3. Fechas con mayor cantidad de ventas acumuladas
SELECT fecha, COUNT(*) AS ventas_del_dia
FROM ventas
GROUP BY fecha
ORDER BY ventas_del_dia DESC;