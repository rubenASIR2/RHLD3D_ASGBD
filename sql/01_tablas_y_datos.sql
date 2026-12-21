-- RHLD 3D · MySQL 8 (Amazon RDS)
-- 1) Tablas y datos (ficticios). Ejecutar con el usuario maestro.
CREATE DATABASE rhld3d CHARACTER SET utf8mb4;
USE rhld3d;

CREATE TABLE departamento (
  id_departamento INT AUTO_INCREMENT NOT NULL,
  nombre VARCHAR(100),
  PRIMARY KEY (id_departamento)
);

CREATE TABLE empleado (
  id_empleado INT AUTO_INCREMENT NOT NULL,
  nombre_apellidos VARCHAR(100),
  dni_nie VARCHAR(20),
  email_corporativo VARCHAR(120),
  telefono VARCHAR(15),
  puesto VARCHAR(50),
  fecha_alta DATE,
  salario DECIMAL(10,2),
  iban_nomina VARCHAR(34),
  id_departamento INT,
  PRIMARY KEY (id_empleado),
  CONSTRAINT fk_empleado_departamento FOREIGN KEY (id_departamento)
    REFERENCES departamento (id_departamento) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE cliente (
  id_cliente INT AUTO_INCREMENT NOT NULL,
  nombre_razon_social VARCHAR(100),
  nif_cif VARCHAR(20),
  email VARCHAR(120),
  telefono VARCHAR(15),
  direccion VARCHAR(200),
  forma_pago VARCHAR(40),
  fecha_alta DATE,
  id_empleado INT,
  PRIMARY KEY (id_cliente),
  CONSTRAINT fk_cliente_empleado FOREIGN KEY (id_empleado)
    REFERENCES empleado (id_empleado) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE solicitud_presupuesto (
  id_solicitud INT AUTO_INCREMENT NOT NULL,
  id_cliente INT,
  id_empleado INT,
  fecha_solicitud DATE,
  descripcion_pieza TEXT,
  material VARCHAR(60),
  dimensiones VARCHAR(100),
  cantidad INT,
  importe DECIMAL(10,2),
  estado VARCHAR(30),
  PRIMARY KEY (id_solicitud),
  CONSTRAINT fk_solicitud_cliente FOREIGN KEY (id_cliente)
    REFERENCES cliente (id_cliente) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_solicitud_empleado FOREIGN KEY (id_empleado)
    REFERENCES empleado (id_empleado) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO departamento (id_departamento, nombre)
VALUES
(1, 'Diseño y fabricación'),
(2, 'Administración'),
(3, 'Comercial');

INSERT INTO empleado (id_empleado, nombre_apellidos, dni_nie, email_corporativo, telefono, puesto, fecha_alta, salario, iban_nomina, id_departamento)
VALUES
(1, 'Ana Ruiz Fernández', '12345678A', 'ana.ruiz@rhld3d.com', '600123451', 'Comercial', '2022-03-15', 1800.00, 'ES1200000000000000000001', 3),
(2, 'Carlos Gómez Martín', '23456789B', 'carlos.gomez@rhld3d.com', '600123452', 'Diseñador 3D', '2021-06-10', 2200.00, 'ES1200000000000000000002', 1),
(3, 'Marta López Sánchez', '34567890C', 'marta.lopez@rhld3d.com', '600123453', 'Administrativa', '2020-01-20', 1900.00, 'ES1200000000000000000003', 2),
(4, 'Javier Pérez Alonso', '45678901D', 'javier.perez@rhld3d.com', '600123454', 'Técnico de impresión', '2023-02-01', 2000.00, 'ES1200000000000000000004', 1),
(5, 'Laura Martín Díaz', '56789012E', 'laura.martin@rhld3d.com', '600123455', 'Comercial', '2022-09-12', 1850.00, 'ES1200000000000000000005', 3),
(6, 'Daniel Torres Ruiz', '67890123F', 'daniel.torres@rhld3d.com', '600123456', 'Modelador 3D', '2021-11-05', 2300.00, 'ES1200000000000000000006', 1),
(7, 'Sofía Sánchez Romero', '78901234G', 'sofia.sanchez@rhld3d.com', '600123457', 'Administrativa', '2023-04-18', 1800.00, 'ES1200000000000000000007', 2),
(8, 'Pablo Fernández Gil', '89012345H', 'pablo.fernandez@rhld3d.com', '600123458', 'Responsable comercial', '2020-07-22', 2500.00, 'ES1200000000000000000008', 3),
(9, 'Elena García Moreno', '90123456J', 'elena.garcia@rhld3d.com', '600123459', 'Técnica de fabricación', '2024-01-10', 1950.00, 'ES1200000000000000000009', 1),
(10, 'Miguel Alonso Castro', '01234567K', 'miguel.alonso@rhld3d.com', '600123460', 'Director administrativo', '2019-05-14', 2800.00, 'ES1200000000000000000010', 2);

INSERT INTO cliente (id_cliente, nombre_razon_social, nif_cif, email, telefono, direccion, forma_pago, fecha_alta, id_empleado)
VALUES
(1, 'Muebles García SL', 'B12345678', 'contacto@mueblesgarcia.com', '610123451', 'Calle Mayor 12, Santander', 'Transferencia', '2023-01-10', 1),
(2, 'Juan Pérez López', '12345678A', 'juanperez@email.com', '610123452', 'Avenida España 24, Torrelavega', 'Tarjeta', '2023-02-15', 5),
(3, 'Arquitectura Norte SL', 'B23456789', 'info@arquitecturanorte.com', '610123453', 'Calle Castilla 8, Bilbao', 'Transferencia', '2023-03-20', 8),
(4, 'Decoraciones Ruiz', '23456789B', 'ruiz@decoraciones.com', '610123454', 'Calle Real 15, Santander', 'Efectivo', '2023-04-05', 1),
(5, 'María Fernández Díaz', '34567890C', 'mariafd@email.com', '610123455', 'Calle La Paz 7, Reinosa', 'Tarjeta', '2023-05-12', 5),
(6, 'Automoción Cantabria SL', 'B34567890', 'contacto@autocantabria.com', '610123456', 'Polígono Industrial 3, Torrelavega', 'Transferencia', '2023-06-18', 8),
(7, 'Pedro Sánchez Ruiz', '45678901D', 'pedrosr@email.com', '610123457', 'Calle Sol 19, Santander', 'Tarjeta', '2023-07-22', 1),
(8, 'Tecnología Moderna SL', 'B45678901', 'info@tecnologiamoderna.com', '610123458', 'Avenida Bilbao 30, Castro Urdiales', 'Transferencia', '2023-08-14', 5),
(9, 'Lucía Gómez Martín', '56789012E', 'lucia.gm@email.com', '610123459', 'Calle Luna 5, Suances', 'Efectivo', '2023-09-03', 8),
(10, 'Construcciones del Norte SL', 'B56789012', 'info@construccionesnorte.com', '610123460', 'Calle Industria 10, Santander', 'Transferencia', '2023-10-11', 1),
(11, 'Antonio Torres Gil', '67890123F', 'antonio.tg@email.com', '610123461', 'Calle Jardines 18, Torrelavega', 'Tarjeta', '2023-11-08', 5),
(12, 'Joyería Elegance SL', 'B67890123', 'contacto@elegance.com', '610123462', 'Calle Burgos 21, Santander', 'Transferencia', '2024-01-16', 8),
(13, 'Carmen Ruiz Alonso', '78901234G', 'carmen.ra@email.com', '610123463', 'Avenida Cantabria 9, Reinosa', 'Efectivo', '2024-02-20', 1),
(14, 'Ingeniería 3D SL', 'B78901234', 'info@ingenieria3d.com', '610123464', 'Polígono Industrial 6, Torrelavega', 'Transferencia', '2024-03-12', 5),
(15, 'Roberto Martín Peña', '89012345H', 'roberto.mp@email.com', '610123465', 'Calle Santander 14, Laredo', 'Tarjeta', '2024-04-25', 8);

INSERT INTO solicitud_presupuesto (id_solicitud, id_cliente, id_empleado, fecha_solicitud, descripcion_pieza, material, dimensiones, cantidad, importe, estado)
VALUES
(1, 1, 1, '2024-01-10', 'Soporte para muebles personalizado', 'PLA', '20x15x5 cm', 10, 150.00, 'Aceptado'),
(2, 2, 5, '2024-01-15', 'Figura decorativa personalizada', 'Resina', '15x10x20 cm', 2, 80.00, 'Pendiente'),
(3, 3, 8, '2024-01-20', 'Maqueta de edificio', 'PLA', '30x20x25 cm', 1, 250.00, 'Enviado'),
(4, 4, 1, '2024-02-02', 'Piezas decorativas para interiores', 'ABS', '10x10x5 cm', 20, 200.00, 'Aceptado'),
(5, 5, 5, '2024-02-10', 'Adorno personalizado', 'Resina', '12x12x18 cm', 3, 90.00, 'Pendiente'),
(6, 6, 8, '2024-02-18', 'Soporte para componentes de automóvil', 'PETG', '25x15x10 cm', 5, 175.00, 'En fabricación'),
(7, 7, 1, '2024-03-01', 'Figura de colección', 'PLA', '18x12x20 cm', 1, 65.00, 'Aceptado'),
(8, 8, 5, '2024-03-12', 'Carcasa para dispositivo electrónico', 'ABS', '15x10x5 cm', 8, 120.00, 'Enviado'),
(9, 9, 8, '2024-03-20', 'Lámpara decorativa', 'PLA', '20x20x30 cm', 2, 110.00, 'Pendiente'),
(10, 10, 1, '2024-04-05', 'Maqueta de vivienda', 'Resina', '40x30x25 cm', 1, 300.00, 'Aceptado'),
(11, 11, 5, '2024-04-15', 'Piezas de repuesto personalizadas', 'PETG', '10x8x5 cm', 15, 135.00, 'En fabricación'),
(12, 12, 8, '2024-04-22', 'Expositor para joyería', 'PLA', '25x15x20 cm', 4, 160.00, 'Enviado'),
(13, 13, 1, '2024-05-02', 'Figura personalizada', 'Resina', '10x10x15 cm', 2, 75.00, 'Pendiente'),
(14, 14, 5, '2024-05-10', 'Prototipo de pieza industrial', 'ABS', '30x20x10 cm', 3, 240.00, 'Aceptado'),
(15, 15, 8, '2024-05-18', 'Soporte para teléfono móvil', 'PLA', '12x8x4 cm', 10, 100.00, 'Enviado'),
(16, 1, 1, '2024-06-01', 'Piezas adicionales para mobiliario', 'PETG', '15x10x5 cm', 12, 144.00, 'Pendiente'),
(17, 3, 8, '2024-06-12', 'Maqueta arquitectónica adicional', 'Resina', '35x25x20 cm', 2, 280.00, 'Aceptado'),
(18, 6, 5, '2024-06-20', 'Protector para componentes mecánicos', 'ABS', '20x15x8 cm', 6, 180.00, 'En fabricación'),
(19, 8, 5, '2024-07-05', 'Carcasa para equipo electrónico', 'PETG', '18x12x6 cm', 5, 125.00, 'Pendiente'),
(20, 10, 1, '2024-07-15', 'Maqueta de local comercial', 'PLA', '45x30x25 cm', 1, 320.00, 'Enviado');
