-- VISTAS


-- VISTA 1:
-- RESUMEN DE PEDIDOS POR CLIENTE

CREATE VIEW vista_resumen_pedidos_cliente AS SELECT c.id_cliente, c.nombre, COUNT(p.id_pedido) AS cantidad_pedidos, COALESCE(SUM(p.total), 0) AS total_gastado 
FROM cliente c LEFT JOIN pedido p ON c.id_cliente = p.id_cliente GROUP BY c.id_cliente, c.nombre;


-- VISTA 2:
-- DESEMPEÑO DE REPARTIDORES

CREATE VIEW vista_desempeno_repartidores AS SELECT r.id_repartidor, r.nombre, r.zona_asignada, COUNT(d.id_domicilio) AS numero_entregas, AVG(TIMESTAMPDIFF(MINUTE, d.hora_salida,d.hora_entrega)
) AS tiempo_promedio_entrega_minutos FROM repartidor r LEFT JOIN domicilio d ON r.id_repartidor = d.id_repartidor WHERE d.hora_entrega IS NOT NULL GROUP BY
r.id_repartidor, r.nombre, r.zona_asignada;


-- VISTA 3:
-- INGREDIENTES CON STOCK BAJO

CREATE VIEW vista_stock_bajo AS SELECT id_ingrediente, nombre, stock, stock_minimo FROM ingrediente WHERE stock <= stock_minimo;
