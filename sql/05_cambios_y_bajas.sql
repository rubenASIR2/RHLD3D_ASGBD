-- RHLD 3D · MySQL 8 (Amazon RDS)
-- Tarea 4. Ejecutar paso a paso con el usuario maestro.
-- Cambio de puesto: ruben pasa de RR. HH. a Comercial
SHOW GRANTS FOR 'ruben'@'10.4.30.111';
REVOKE 'rol_rrhh' FROM 'ruben'@'10.4.30.111';
GRANT 'rol_comercial' TO 'ruben'@'10.4.30.111';
SET DEFAULT ROLE 'rol_comercial' TO 'ruben'@'10.4.30.111';
SHOW GRANTS FOR 'ruben'@'10.4.30.111';

-- Baja: bloquear, comprobar y eliminar
SHOW GRANTS FOR 'generico'@'10.4.30.114';
ALTER USER 'generico'@'10.4.30.114' ACCOUNT LOCK;
SHOW GRANTS FOR 'generico'@'10.4.30.114';
DROP USER 'generico'@'10.4.30.114';
SELECT user, host FROM mysql.user WHERE user = 'generico';
