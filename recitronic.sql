--M5-AE3-ABP-Ejercicio grupal--
--Integrantes:
--Matias Lagos
--Natalia Rodriguez
--Nathalia Rojas
--Johana Torres
CREATE DATABASE IF NOT EXISTS recitronic;
USE recitronic;

CREATE TABLE Articulos
(
  id_articulo   INT     NOT NULL AUTO_INCREMENT UNIQUE,
  id_cliente    INT     NOT NULL,
  tipo_articulo VARCHAR (100) NOT NULL,
  estado        VARCHAR (15) NOT NULL,
  PRIMARY KEY (id_articulo)
);

CREATE TABLE Citas
(
  id_cita    INT      NOT NULL AUTO_INCREMENT UNIQUE,
  id_cliente INT      NOT NULL,
  fecha_hora DATETIME NOT NULL,
  PRIMARY KEY (id_cita)
);

CREATE TABLE Clientes
(
  id_cliente INT     NOT NULL AUTO_INCREMENT UNIQUE,
  nombre     VARCHAR (100) NOT NULL,
  telefono   VARCHAR (12) NOT NULL,
  direccion  VARCHAR (100) NOT NULL,
  PRIMARY KEY (id_cliente)
);

CREATE TABLE Pagos
(
  id_pago    INT           NOT NULL AUTO_INCREMENT UNIQUE,
  id_cliente INT           NOT NULL,
  monto      DECIMAL(10,2) NOT NULL,
  fecha_pago DATETIME      NOT NULL,
  PRIMARY KEY (id_pago)
);

ALTER TABLE Articulos
  ADD CONSTRAINT FK_Clientes_TO_Articulos
    FOREIGN KEY (id_cliente)
    REFERENCES Clientes (id_cliente);

ALTER TABLE Citas
  ADD CONSTRAINT FK_Clientes_TO_Citas
    FOREIGN KEY (id_cliente)
    REFERENCES Clientes (id_cliente);

ALTER TABLE Pagos
  ADD CONSTRAINT FK_Clientes_TO_Pagos
    FOREIGN KEY (id_cliente)
    REFERENCES Clientes (id_cliente);

INSERT INTO Clientes (nombre, telefono, direccion) VALUES
('Juan Perez', '+56934567890', 'Calle Falsa 123'),
('Maria Gomez', '+56998765432', 'Avenida Siempre Viva 742'),
('Carlos Sanchez', '+56912345678', 'Boulevard Central 456');

INSERT INTO Articulos (id_cliente, tipo_articulo, estado) VALUES
(1,'Computador', 'Pendiente'),
(2,'Smartphone', 'Reciclado'),
(3, 'Tablet', 'Pendiente'),
(2, 'Impresora', 'Reciclado'),
(3, 'Monitor', 'Pendiente');

INSERT INTO Citas (id_cliente, fecha_hora) VALUES
(1, '2023-06-01 10:00:00'),
(2, '2023-06-02 14:30:00'),
(3, '2023-06-03 09:15:00');


INSERT INTO Pagos (id_cliente, monto, fecha_pago) VALUES
(1, 150.00, '2023-06-01 09:00:00'),
(2, 200.50, '2023-06-02 13:30:00'),
(3, 75.25, '2023-06-02 11:45:00'); 

-- COMMENT Actualizar cita para un cliente si se presenta un conflicto de horario
UPDATE Citas
SET fecha_hora = '2023-06-01 11:00:00'
WHERE id_cliente = 1 AND fecha_hora = '2023-06-01 10:00:00';

-- COMMENT Actualizar estado de un artículo de "Pendiente" a "Reciclado"
UPDATE Articulos
SET estado = 'Reciclado'
WHERE id_articulo = 3 AND estado = 'Pendiente';

-- COMMENT Eliminar registro de articulos reclicados por error
DELETE FROM Articulos
WHERE id_articulo = 4 AND estado = 'Reciclado';

-- COMMENT Eliminar cita cancelada por el cliente
DELETE FROM Citas   
WHERE id_cita = 2 AND id_cliente = 2;

-- COMMENT Iniciar la transacción
SET AUTOCOMMIT = 0;
START TRANSACTION;
INSERT INTO Clientes (nombre, telefono, direccion) VALUES ('Ana Torres', '+56912345679', 'Calle Nueva 456');
INSERT INTO Articulos (id_cliente, tipo_articulo, estado) VALUES (4, 'Impresora', 'Pendiente');
INSERT INTO Citas (id_cliente, fecha_hora) VALUES (4, '2023-06-04 15:00:00');
UPDATE Articulos SET estado = 'Reciclado' WHERE id_articulo = 1;
DELETE FROM Articulos WHERE id_articulo = 5 AND estado = 'Pendiente';
COMMIT;
-- COMMENT Manejo de errores en la transacción
--ROLLBACK;

-- COMMENT Fallo de Insert en tabla cita dado que el cliente no existe
INSERT INTO Citas (id_cliente, fecha_hora) VALUES (6, '2023-06-05 15:00:00');
