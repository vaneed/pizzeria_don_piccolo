-- 1. Consulta SQL que muestre el nombre del cliente, el ID del pedido, el total y el estado del pedido

SELECT c.nombre AS cliente, p.id_pedido, p.total, p.estado 
FROM cliente c INNER JOIN pedido p ON c.id_cliente = p.id_cliente;


-- 2. Mostrar los pedidos con estado entregado cuya fecha esté entre dos fechas dadas (usa BETWEEN)

SELECT p.id_pedido, c.nombre as cliente, p.fecha_hora, p.total, p.estado
FROM pedido p INNER JOIN cliente c on p.id_cliente = c.id_cliente WHERE p.estado = 'entregado'
AND DATE(p.fecha_hora) BETWEEN '2026-08-01' AND '2026-08-31';


-- 3. Mostrar cuántos pedidos se hicieron por cada método de pago y el total acumulado (GROUP BY)

SELECT metodo_pago, COUNT(*) as cantidad_pedidos, SUM(total) as total_acumulado
FROM pedido GROUP BY metodo_pago;


-- 4. Mostrar los clientes que tengan más de 5 pedidos en total (usa HAVING COUNT(*) > 5)

SELECT c.id_cliente, c.nombre, COUNT(*) as cantidad_pedidos FROM cliente c
INNER JOIN pedido p on c.id_cliente = p.id_cliente GROUP BY c.id_cliente, c.nombre
HAVING COUNT(*) > 5;