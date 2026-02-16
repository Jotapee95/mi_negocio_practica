CREATE DATABASE IF NOT EXISTS mi_negocio;
USE mi_negocio;

CREATE TABLE clientes (
id_cliente INT PRIMARY KEY,
nombre VARCHAR(50),
email VARCHAR(50),
telefono VARCHAR(20),
borrado INT DEFAULT 0
);

CREATE TABLE productos (
id_producto INT PRIMARY KEY,
nombre VARCHAR(50),
precio DECIMAL(10,2),
borrado INT DEFAULT 0
);

CREATE TABLE pedidos (
id_pedido INT PRIMARY KEY,
id_cliente INT,
id_producto INT,
fecha DATE,
FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

INSERT INTO clientes VALUES (1,'Juan Pérez','juan@mail.com','600111222',0),(2,'Ana López','ana@mail.com','600333444',0);
INSERT INTO productos VALUES (1,'Ratón Óptico',15.50,0),(2,'Teclado Mecánico',45.00,0);
INSERT INTO pedidos VALUES (1,1,2,'2024-05-20');
