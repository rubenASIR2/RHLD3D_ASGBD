-- RHLD 3D · MySQL 8 (Amazon RDS)
-- 3) Vistas y permisos de lectura. Ejecutar después de 01 y 02.
USE rhld3d;

CREATE VIEW vista_rrhh_empleados AS
SELECT
    e.id_empleado,
    e.nombre_apellidos,
    e.puesto,
    d.nombre AS departamento,
    e.salario,
    TIMESTAMPDIFF(YEAR, e.fecha_alta, CURDATE()) AS antiguedad
FROM empleado e
JOIN departamento d
    ON e.id_departamento = d.id_departamento;

CREATE VIEW vista_comercial_clientes AS
SELECT
    c.id_cliente,
    c.nombre_razon_social,
    c.email,
    c.telefono,
    e.nombre_apellidos AS empleado,
    e.email_corporativo AS email_empleado,
    e.telefono AS telefono_empleado
FROM cliente c
JOIN empleado e
    ON c.id_empleado = e.id_empleado;

CREATE VIEW vista_tecnico_solicitudes AS
SELECT id_solicitud, fecha_solicitud, descripcion_pieza,
material, dimensiones, cantidad, estado
FROM solicitud_presupuesto;

CREATE VIEW vista_direccion_departamentos AS
SELECT d.nombre AS departamento,
COUNT(e.id_empleado) AS numero_empleados,
ROUND(AVG(e.salario), 2) AS salario_medio
FROM departamento d
LEFT JOIN empleado e ON d.id_departamento = e.id_departamento
GROUP BY d.id_departamento, d.nombre;

CREATE VIEW vista_direccion_importes AS
SELECT DATE_FORMAT(fecha_solicitud, '%Y-%m') AS mes,
COUNT(id_solicitud) AS numero_solicitudes,
SUM(importe) AS importe_total
FROM solicitud_presupuesto
GROUP BY DATE_FORMAT(fecha_solicitud, '%Y-%m');

GRANT SELECT ON rhld3d.vista_rrhh_empleados TO 'rol_rrhh';
GRANT SELECT ON rhld3d.vista_comercial_clientes TO 'rol_comercial';
GRANT SELECT ON rhld3d.vista_tecnico_solicitudes TO 'rol_tecnico';
GRANT SELECT ON rhld3d.vista_direccion_departamentos TO 'rol_direccion';
GRANT SELECT ON rhld3d.vista_direccion_importes TO 'rol_direccion';
