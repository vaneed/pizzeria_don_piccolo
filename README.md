# 🍕 Pizzería Don Piccolo - Base de Datos MySQL

## 📋 Descripción

Este proyecto consiste en una base de datos relacional para gestionar los procesos de **Pizzería Don Piccolo**.

El sistema permite administrar:

- 👤 Clientes
- 🍕 Pizzas
- 🧀 Ingredientes
- 📝 Pedidos
- 🛵 Repartidores
- 🏠 Domicilios
- 💳 Pagos

También incluye **funciones, procedimientos, triggers y vistas** para automatizar procesos.

---

<img width="870" height="1029" alt="Captura desde 2026-08-27 11-08-30" src="https://github.com/user-attachments/assets/803d887d-8e0c-4ec3-b0c5-5af036ffe469" />


## 🗄️ Tablas y relaciones

### `cliente`

Registra la información de los clientes.

**Relación:**

```text
CLIENTE 1 ───── N PEDIDO
```

### `pizza`

Almacena las pizzas disponibles, incluyendo nombre, tamaño, precio y tipo.

### `ingrediente`

Controla los ingredientes, su stock y costo.

### `pizza_ingrediente`

Relaciona las pizzas con los ingredientes.

```text
PIZZA N ───── M INGREDIENTE
```

### `pedido`

Registra los pedidos realizados por los clientes.

### `detalle_pedido`

Permite registrar una o varias pizzas en cada pedido.

```text
PEDIDO 1 ───── N DETALLE_PEDIDO
PIZZA 1 ───── N DETALLE_PEDIDO
```

### `repartidor`

Registra los repartidores, su zona y disponibilidad.

### `domicilio`

Registra la información de las entregas.

```text
PEDIDO 1 ───── 1 DOMICILIO
REPARTIDOR 1 ───── N DOMICILIO
```

### `pago`

Registra los pagos realizados por cada pedido.

```text
PEDIDO 1 ───── 1 PAGO
```

### `historial_precios`

Registra los cambios realizados en los precios de las pizzas.

---

## ⚙️ Funciones y automatización

### Funciones

- `calcular_total_pedido()` calcula el valor de las pizzas, envío e IVA.
- `calcular_ganancia_neta_diaria()` calcula las ventas menos los costos de ingredientes.

### Procedimiento

- `finalizar_domicilio()` registra la entrega de un domicilio.

### Triggers

- Descuenta ingredientes del stock cuando se realiza un pedido.
- Guarda los cambios de precio de una pizza.
- Cambia el pedido a `entregado`.
- Marca al repartidor como disponible después de una entrega.

---

## 👁️ Vistas

- `vista_resumen_pedidos_cliente`
- `vista_desempeno_repartidores`
- `vista_stock_bajo`

Ejemplo:

```sql
SELECT * FROM vista_resumen_pedidos_cliente;
```

---

## 🔍 Ejemplos de consultas

### Clientes con pedidos entre dos fechas

```sql
SELECT DISTINCT c.nombre, p.id_pedido, p.fecha_hora
FROM cliente c
INNER JOIN pedido p ON c.id_cliente = p.id_cliente
WHERE DATE(p.fecha_hora)
BETWEEN '2026-08-01' AND '2026-08-31';
```

### Pizzas más vendidas

```sql
SELECT p.nombre, SUM(dp.cantidad) AS cantidad_vendida
FROM pizza p
INNER JOIN detalle_pedido dp ON p.id_pizza = dp.id_pizza
GROUP BY p.id_pizza, p.nombre
ORDER BY cantidad_vendida DESC;
```

### Búsqueda de pizza por nombre

```sql
SELECT *
FROM pizza
WHERE nombre LIKE '%pepperoni%';
```

### Clientes frecuentes

```sql
SELECT nombre, telefono
FROM cliente
WHERE id_cliente IN (
    SELECT id_cliente
    FROM pedido
    GROUP BY id_cliente
    HAVING COUNT(id_pedido) > 5
);
```

---

## ▶️ Instrucciones de ejecución

1. Abre MySQL Workbench o la terminal de MySQL.
2. Ejecuta el archivo:

```text
pizzeria_don_piccolo.sql
```

3. Selecciona la base de datos:

```sql
USE pizzeria_don_piccolo;
```

4. Verifica las tablas:

```sql
SHOW TABLES;
```

5. Puedes consultar la información con:

```sql
SELECT * FROM cliente;
```

---

## 👩‍💻 Desarrollado por

**Nicoll Vanessa Diaz Valdes**
