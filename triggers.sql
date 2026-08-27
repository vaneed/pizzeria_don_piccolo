-- TRIGGERS


DELIMITER //

-- TRIGGER PARA DESCONTAR INGREDIENTES
-- CUANDO SE AGREGA UNA PIZZA AL PEDIDO

CREATE TRIGGER descontar_stock_ingredientes
AFTER INSERT ON detalle_pedido
FOR EACH ROW
BEGIN

    UPDATE ingrediente i
    INNER JOIN pizza_ingrediente pi
        ON i.id_ingrediente = pi.id_ingrediente

    SET i.stock = i.stock - (
        pi.cantidad * NEW.cantidad
    )

    WHERE pi.id_pizza = NEW.id_pizza;

END //

DELIMITER ;


DELIMITER //

-- TRIGGER DE AUDITORIA
-- REGISTRA CAMBIOS EN EL PRECIO DE LAS PIZZAS

CREATE TRIGGER historial_cambio_precio_pizza
AFTER UPDATE ON pizza
FOR EACH ROW
BEGIN

    IF OLD.precio_base <> NEW.precio_base THEN

        INSERT INTO historial_precios (
            id_pizza,
            precio_anterior,
            precio_nuevo
        )
        VALUES (
            OLD.id_pizza,
            OLD.precio_base,
            NEW.precio_base
        );

    END IF;

END //

DELIMITER ;


DELIMITER //

-- TRIGGER PARA CAMBIAR EL ESTADO DEL PEDIDO
-- A ENTREGADO CUANDO SE REGISTRA LA HORA DE ENTREGA

CREATE TRIGGER actualizar_estado_pedido_entregado
AFTER UPDATE ON domicilio
FOR EACH ROW
BEGIN

    IF OLD.hora_entrega IS NULL
       AND NEW.hora_entrega IS NOT NULL THEN

        UPDATE pedido
        SET estado = 'entregado'
        WHERE id_pedido = NEW.id_pedido;

    END IF;

END //

DELIMITER ;


DELIMITER //

-- TRIGGER PARA MARCAR AL REPARTIDOR
-- COMO DISPONIBLE CUANDO TERMINA EL DOMICILIO

CREATE TRIGGER repartidor_disponible_despues_entrega
AFTER UPDATE ON domicilio
FOR EACH ROW
BEGIN

    IF OLD.hora_entrega IS NULL
       AND NEW.hora_entrega IS NOT NULL THEN

        UPDATE repartidor
        SET estado = 'disponible'
        WHERE id_repartidor = NEW.id_repartidor;

    END IF;

END //

DELIMITER ;


DELIMITER //

-- TRIGGER PARA MARCAR AL REPARTIDOR
-- COMO NO DISPONIBLE CUANDO SALE A DOMICILIO

CREATE TRIGGER repartidor_no_disponible
AFTER UPDATE ON domicilio
FOR EACH ROW
BEGIN

    IF OLD.hora_salida IS NULL
       AND NEW.hora_salida IS NOT NULL THEN

        UPDATE repartidor
        SET estado = 'no disponible'
        WHERE id_repartidor = NEW.id_repartidor;

    END IF;

END //

DELIMITER ;