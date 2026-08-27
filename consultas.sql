-- CONSULTAS

-- 1. CLIENTES CON PEDIDOS ENTRE DOS FECHAS
-- BETWEEN

SELECT DISTINCT
    c.nombre,
    p.id_pedido,
    p.fecha_hora
FROM cliente c
INNER JOIN pedido p
    ON c.id_cliente = p.id_cliente
WHERE DATE(p.fecha_hora)
BETWEEN '2026-08-01' AND '2026-08-31';


-- 2. PIZZAS MAS VENDIDAS
-- GROUP BY Y COUNT

SELECT
    pi.nombre,
    COUNT(dp.id_detalle) AS veces_vendida,
    SUM(dp.cantidad) AS cantidad_total_vendida
FROM pizza pi
INNER JOIN detalle_pedido dp
    ON pi.id_pizza = dp.id_pizza
GROUP BY
    pi.id_pizza,
    pi.nombre
ORDER BY cantidad_total_vendida DESC;


-- 3. PEDIDOS POR REPARTIDOR
-- JOIN

SELECT
    r.nombre AS repartidor,
    p.id_pedido,
    p.estado,
    p.total
FROM repartidor r
INNER JOIN domicilio d
    ON r.id_repartidor = d.id_repartidor
INNER JOIN pedido p
    ON d.id_pedido = p.id_pedido
ORDER BY r.nombre;


-- 4. PROMEDIO DE ENTREGA POR ZONA
-- AVG Y JOIN

SELECT
    r.zona_asignada,

    AVG(
        TIMESTAMPDIFF(
            MINUTE,
            d.hora_salida,
            d.hora_entrega
        )
    ) AS promedio_minutos

FROM domicilio d
INNER JOIN repartidor r
    ON d.id_repartidor = r.id_repartidor

WHERE d.hora_entrega IS NOT NULL

GROUP BY r.zona_asignada;


-- 5. CLIENTES QUE GASTARON MAS DE UN MONTO
-- HAVING

SELECT
    c.nombre,
    SUM(p.total) AS total_gastado
FROM cliente c
INNER JOIN pedido p
    ON c.id_cliente = p.id_cliente

WHERE p.estado = 'entregado'

GROUP BY
    c.id_cliente,
    c.nombre

HAVING SUM(p.total) > 100000;


-- 6. BUSQUEDA PARCIAL DEL NOMBRE DE UNA PIZZA
-- LIKE

SELECT *
FROM pizza
WHERE nombre LIKE '%pepperoni%';


-- 7. SUBCONSULTA PARA CLIENTES FRECUENTES
-- MAS DE 5 PEDIDOS EN EL MES

SELECT
    nombre,
    telefono,
    correo
FROM cliente
WHERE id_cliente IN (

    SELECT id_cliente
    FROM pedido
    WHERE YEAR(fecha_hora) = YEAR(CURDATE())
    AND MONTH(fecha_hora) = MONTH(CURDATE())

    GROUP BY id_cliente

    HAVING COUNT(id_pedido) > 5

);