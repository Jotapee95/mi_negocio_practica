CREATE DATABASE IF NOT EXISTS mi_negocio;
USE mi_negocio;

CREATE TABLE clientes (
id_cliente INT PRIMARY KEY,
nombre VARCHAR(100),
email VARCHAR(100),
telefono VARCHAR(20),
borrado INT DEFAULT 0
);

CREATE TABLE productos (
id_producto INT PRIMARY KEY,
nombre VARCHAR(100),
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

INSERT INTO clientes VALUES
(1, 'Juan Perez', 'juan@mail.com', '600111222', 0),
(2, 'Ana Lopez', 'ana@mail.com', '600333444', 0),
(3, 'Carlos Garcia', 'carlos@mail.com', '600555666', 0),
(4, 'Maria Rodriguez', 'maria@mail.com', '600777888', 0),
(5, 'Luis Fernandez', 'luis@mail.com', '600999000', 0),
(6, 'Elena Martinez', 'elena@mail.com', '611222333', 0),
(7, 'Pablo Sanchez', 'pablo@mail.com', '622333444', 0),
(8, 'Lucia Gomez', 'lucia@mail.com', '633444555', 0),
(9, 'Jorge Diaz', 'jorge@mail.com', '644555666', 0),
(10, 'Irene Moreno', 'irene@mail.com', '655666777', 0);

INSERT INTO productos VALUES
(1, 'Raton Optico', 15.50, 0),
(2, 'Teclado Mecanico', 45.00, 0),
(3, 'Monitor 24 Pulgadas', 120.99, 0),
(4, 'Auriculares Gaming', 35.00, 0),
(5, 'Webcam HD', 29.95, 0),
(6, 'Alfombrilla XL', 12.00, 0),
(7, 'Disco Duro SSD 500GB', 55.00, 0),
(8, 'Memoria RAM 8GB', 40.00, 0),
(9, 'Altavoces Bluetooth', 25.50, 0),
(10, 'Microfono USB', 49.90, 0);

INSERT INTO pedidos VALUES
(1, 1, 2, '2024-05-15'),
(2, 3, 1, '2024-05-16'),
(3, 5, 7, '2024-05-17'),
(4, 2, 10, '2024-05-18'),
(5, 8, 3, '2024-05-19');
