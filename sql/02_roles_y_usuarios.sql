-- RHLD 3D · MySQL 8 (Amazon RDS)
-- 2) Roles y usuarios. Sustituir cada <CONTRASEÑA_...> al ejecutar; no subirla al repositorio.

CREATE ROLE 'rol_rrhh';
CREATE ROLE 'rol_comercial';
CREATE ROLE 'rol_tecnico';
CREATE ROLE 'rol_direccion';

CREATE USER 'ruben'@'10.4.30.111' IDENTIFIED BY '<CONTRASEÑA_RUBEN>';
CREATE USER 'hugo'@'10.4.30.112' IDENTIFIED BY '<CONTRASEÑA_HUGO>';
CREATE USER 'daniel'@'10.4.30.113' IDENTIFIED BY '<CONTRASEÑA_DANIEL>';
CREATE USER 'generico'@'10.4.30.114' IDENTIFIED BY '<CONTRASEÑA_GENERICO>';

GRANT 'rol_rrhh' TO 'ruben'@'10.4.30.111';
GRANT 'rol_comercial' TO 'hugo'@'10.4.30.112';
GRANT 'rol_tecnico' TO 'daniel'@'10.4.30.113';
GRANT 'rol_direccion' TO 'generico'@'10.4.30.114';

SET DEFAULT ROLE 'rol_rrhh' TO 'ruben'@'10.4.30.111';
SET DEFAULT ROLE 'rol_comercial' TO 'hugo'@'10.4.30.112';
SET DEFAULT ROLE 'rol_tecnico' TO 'daniel'@'10.4.30.113';
SET DEFAULT ROLE 'rol_direccion' TO 'generico'@'10.4.30.114';
