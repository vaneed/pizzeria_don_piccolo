-- FUNCIONES


DELIMITER //

-- FUNCION PARA CALCULAR EL TOTAL DEL PEDIDO
-- PIZZAS + COSTO ENVIO + IVA DEL 19%

CREATE FUNCTION calcular_total_pedido(
    p_id_pedido INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN

    DECLARE subtotal DECIMAL(10,2) DEFAULT 0;
    DECLARE envio DECIMAL(10,2) DEFAULT 0;
    DECLARE iva DECIMAL(10,2) DEFAULT 0;

    SELECT COALESCE(
        SUM(cantidad * precio_unitario),
        0
    )
    INTO subtotal
    FROM detalle_pedido
    WHERE id_pedido = p_id_pedido;

    SELECT COALESCE(
        costo_envio,
        0
    )
    INTO envio
    FROM domicilio
    WHERE id_pedido = p_id_pedido;

    SET iva = subtotal * 0.19;

    RETURN subtotal + envio + iva;

END //

DELIMITER ;


DELIMITER //

-- FUNCION PARA CALCULAR LA GANANCIA NETA DIARIA
-- VENTAS - COSTOS DE LOS INGREDIENTES UTILIZADOS

CREATE FUNCTION calcular_ganancia_neta_diaria(
    p_fecha DATE
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN

    DECLARE ventas DECIMAL(10,2) DEFAULT 0;
    DECLARE costos DECIMAL(10,2) DEFAULT 0;

    -- TOTAL DE VENTAS DEL DIA
    SELECT COALESCE(SUM(total), 0)
    INTO ventas
    FROM pedido
    WHERE DATE(fecha_hora) = p_fecha
    AND estado = 'entregado';

    -- COSTO DE INGREDIENTES USADOS
    SELECT COALESCE(
        SUM(
            dp.cantidad *
            pi.cantidad *
            i.costo_unitario
        ),
        0
    )
    INTO costos
    FROM detalle_pedido dp
    INNER JOIN pedido p
        ON dp.id_pedido = p.id_pedido
    INNER JOIN pizza_ingrediente pi
        ON dp.id_pizza = pi.id_pizza
    INNER JOIN ingrediente i
        ON pi.id_ingrediente = i.id_ingrediente
    WHERE DATE(p.fecha_hora) = p_fecha
    AND p.estado = 'entregado';

    RETURN ventas - costos;

END //

DELIMITER ;

-- =====================================================
-- 3. PROCEDIMIENTO
-- =====================================================

DELIMITER //

CREATE PROCEDURE finalizar_domicilio(
    IN p_id_domicilio INT
)
BEGIN

    UPDATE domicilio
    SET hora_entrega = NOW()
    WHERE id_domicilio = p_id_domicilio;

END //

DELIMITER ;