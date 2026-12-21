-- RHLD 3D · MySQL 8 (Amazon RDS)
-- Permisos I/U de la matriz. NO se ejecutaron en las capturas: ejecutarlos y capturar SHOW GRANTS.
-- El SELECT sobre la clave es necesario para poder usar UPDATE ... WHERE id = n.
USE rhld3d;

-- Recursos humanos
GRANT INSERT, UPDATE, SELECT (id_departamento) ON rhld3d.departamento TO 'rol_rrhh';
GRANT INSERT, UPDATE, SELECT (id_empleado) ON rhld3d.empleado TO 'rol_rrhh';

-- Comercial
GRANT INSERT, UPDATE, SELECT (id_cliente) ON rhld3d.cliente TO 'rol_comercial';
GRANT INSERT, UPDATE, SELECT (id_solicitud) ON rhld3d.solicitud_presupuesto TO 'rol_comercial';

-- Técnico: solo las características de la pieza
GRANT UPDATE (descripcion_pieza, material, dimensiones, cantidad), SELECT (id_solicitud)
  ON rhld3d.solicitud_presupuesto TO 'rol_tecnico';
