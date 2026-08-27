CREATE DATABASE pizzeria_don_piccolo;
USE pizzeria_don_piccolo;


-- TABLAS

-- TABLA CLIENTES
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    correo VARCHAR(100) UNIQUE
);

-- TABLA INGREDIENTES
CREATE TABLE ingrediente (
    id_ingrediente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    stock DECIMAL(10,2) NOT NULL DEFAULT 0,
    stock_minimo DECIMAL(10,2) NOT NULL DEFAULT 0,
    costo_unitario DECIMAL(10,2) NOT NULL
);

-- TABLA PIZZAS
CREATE TABLE pizza (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tamanio VARCHAR(30) NOT NULL,
    precio_base DECIMAL(10,2) NOT NULL,
    tipo ENUM('vegetariana', 'especial', 'clasica') NOT NULL,
    disponible BOOLEAN DEFAULT TRUE
);

-- RELACION MUCHOS A MUCHOS ENTRE PIZZAS E INGREDIENTES
CREATE TABLE pizza_ingrediente (
    id_pizza INT,
    id_ingrediente INT,
    cantidad DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (id_pizza, id_ingrediente),

    FOREIGN KEY (id_pizza)
        REFERENCES pizza(id_pizza)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (id_ingrediente)
        REFERENCES ingrediente(id_ingrediente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- TABLA REPARTIDORES
CREATE TABLE repartidor (
    id_repartidor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    zona_asignada VARCHAR(100) NOT NULL,
    estado ENUM('disponible', 'no disponible') DEFAULT 'disponible'
);

-- TABLA PEDIDOS
CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    metodo_pago ENUM('efectivo', 'tarjeta', 'app') NOT NULL,
    estado ENUM('pendiente', 'en preparacion', 'entregado', 'cancelado') DEFAULT 'pendiente', total DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- DETALLE DEL PEDIDO
-- PERMITE QUE UN PEDIDO TENGA UNA O VARIAS PIZZAS
CREATE TABLE detalle_pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_pizza INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (id_pedido)
        REFERENCES pedido(id_pedido)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (id_pizza)
        REFERENCES pizza(id_pizza)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- TABLA DOMICILIOS
CREATE TABLE domicilio (
    id_domicilio INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL UNIQUE,
    id_repartidor INT NOT NULL,
    hora_salida DATETIME NULL,
    hora_entrega DATETIME NULL,
    distancia DECIMAL(10,2) NOT NULL,
    costo_envio DECIMAL(10,2) NOT NULL DEFAULT 0,

    FOREIGN KEY (id_pedido)
        REFERENCES pedido(id_pedido)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (id_repartidor)
        REFERENCES repartidor(id_repartidor)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- TABLA PAGOS
CREATE TABLE pago (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL UNIQUE,
    metodo_pago ENUM('efectivo', 'tarjeta', 'app') NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    fecha_pago DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_pedido)
        REFERENCES pedido(id_pedido)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- TABLA DE AUDITORIA DE PRECIOS
CREATE TABLE historial_precios (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    id_pizza INT NOT NULL,
    precio_anterior DECIMAL(10,2) NOT NULL,
    precio_nuevo DECIMAL(10,2) NOT NULL,
    fecha_modificacion DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_pizza)
        REFERENCES pizza(id_pizza)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);