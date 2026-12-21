# RHLD 3D · Memoria técnica

ASGBD · Grupo 2

- [Base de datos](#base-de-datos)
- Scripts: [tablas y datos](sql/01_tablas_y_datos.sql) · [roles y usuarios](sql/02_roles_y_usuarios.sql) · [vistas y permisos](sql/03_vistas_y_permisos.sql) · [permisos de escritura (pendientes)](sql/04_permisos_escritura_PENDIENTE.sql) · [cambios y bajas](sql/05_cambios_y_bajas.sql)

# Base de datos

## 1. La empresa y sus funciones

RHLD 3D es una empresa dedicada al diseño y la fabricación de piezas personalizadas mediante impresión 3D (soportes, maquetas, prototipos, carcasas y figuras) para particulares y empresas. Trabaja con materiales como PLA, ABS, PETG y resina. La base de datos guarda sus departamentos, empleados, clientes y solicitudes de presupuesto. Todos los datos son ficticios.

| Función | Tareas | Usuario | Rol |
|---|---|---|---|
| Recursos humanos | Gestiona departamentos y empleados | `ruben` | `rol_rrhh` |
| Comercial | Gestiona clientes y solicitudes de presupuesto | `hugo` | `rol_comercial` |
| Técnico | Actualiza las características de las piezas | `daniel` | `rol_tecnico` |
| Dirección | Consulta información agregada, sin modificar | `generico` | `rol_direccion` |

La tabla refleja la asignación inicial. En la tarea 4, `ruben` pasa a Comercial y `generico` se da de baja.

El usuario maestro (`administrador`) solo se usa para administrar; ningún empleado trabaja con él.

## 2. Entorno e infraestructura

El trabajo se realiza en AWS Academy (Learner Lab). Para controlar el coste se usa una instancia `db.t4g.micro`, Single-AZ, con 20 GB, y se detiene al terminar cada sesión. Antes de borrarla se hará una instantánea para la segunda parte.

El motor es MySQL 8.4 (no MariaDB), porque en la segunda parte se migrará a Amazon Aurora compatible con MySQL. La base de datos de la empresa está separada de la de WordPress, ya que la web está expuesta a Internet.

### 2.1 Red y grupo de seguridad inicial

![vpc mapa](capturas/01_vpc_mapa.png)

![sg reglas entrada inicial](capturas/02_sg_reglas_entrada_inicial.png)

![sg reglas salida](capturas/03_sg_reglas_salida.png)

![sg creado](capturas/04_sg_creado.png)

> Estas reglas iniciales (22 y 3306 abiertos a `0.0.0.0/0`) no cumplen el requisito final. La configuración exigida se trata en el apartado 9.

### 2.2 Creación de la instancia RDS

![rds motor](capturas/05_rds_motor.png)

![rds single az](capturas/06_rds_single_az.png)

![rds version usuario](capturas/07_rds_version_usuario.png)

![rds credenciales](capturas/08_rds_credenciales.png)

![rds clase almacenamiento](capturas/09_rds_clase_almacenamiento.png)

![rds red sin acceso publico](capturas/10_rds_red_sin_acceso_publico.png)

![rds crear](capturas/11_rds_crear.png)

![rds creando](capturas/12_rds_creando.png)

![rds disponible](capturas/13_rds_disponible.png)

### 2.3 Máquina de administración

La RDS no tiene acceso público: se entra por SSH en una instancia EC2 de la misma VPC (IP privada `10.4.30.111`) y desde allí se usa el cliente `mysql`.

![ec2admin ami](capturas/14_ec2admin_ami.png)

![ec2admin tipo](capturas/15_ec2admin_tipo.png)

![ec2admin red](capturas/16_ec2admin_red.png)

![ec2admin disco](capturas/17_ec2admin_disco.png)

![ec2admin ssh](capturas/18_ec2admin_ssh.png)

![ec2admin conectada](capturas/19_ec2admin_conectada.png)

![instalar cliente](capturas/20_instalar_cliente.png)

![conexion maestro](capturas/21_conexion_maestro.png)

![show databases](capturas/22_show_databases.png)

## 3. Tarea 1: tablas y datos

Script: [`sql/01_tablas_y_datos.sql`](sql/01_tablas_y_datos.sql)

![diagrama eer](capturas/23_diagrama_eer.png)

![crear bd](capturas/24_crear_bd.png)

![t departamento](capturas/25_t_departamento.png)

![t empleado](capturas/26_t_empleado.png)

![t cliente](capturas/27_t_cliente.png)

![t solicitud](capturas/28_t_solicitud.png)

Se insertan 3 departamentos, 10 empleados, 15 clientes y 20 solicitudes.

![ins departamento](capturas/29_ins_departamento.png)

![ins empleado](capturas/30_ins_empleado.png)

![ins cliente](capturas/31_ins_cliente.png)

![ins solicitud](capturas/32_ins_solicitud.png)

> **Pendiente:** captura del contenido de las cuatro tablas (`SELECT * FROM ...`) con el usuario maestro.

## 4. Matriz de permisos

S = `SELECT`, I = `INSERT`, U = `UPDATE`, — = sin permiso.

### Sobre las tablas

| Función | departamento | empleado | cliente | solicitud_presupuesto |
|---|---|---|---|---|
| Recursos humanos | I, U | I, U | — | — |
| Comercial | — | — | I, U | I, U |
| Técnico | — | — | — | U |
| Dirección | — | — | — | — |

### Sobre las vistas

| Vista | RR. HH. | Comercial | Técnico | Dirección |
|---|---|---|---|---|
| `vista_rrhh_empleados` | S | — | — | — |
| `vista_comercial_clientes` | — | S | — | — |
| `vista_tecnico_solicitudes` | — | — | S | — |
| `vista_direccion_departamentos` | — | — | — | S |
| `vista_direccion_importes` | — | — | — | S |

La lectura se concede solo sobre las vistas. Recursos humanos necesita mantener los datos del personal; Comercial, dar de alta clientes y solicitudes y actualizar importes y estados; Técnico, ajustar descripción, material, dimensiones y cantidad; Dirección solo consulta.

> **Estado:** en las capturas solo están concedidos los `SELECT` sobre las vistas. Los permisos I/U están preparados en [`sql/04_permisos_escritura_PENDIENTE.sql`](sql/04_permisos_escritura_PENDIENTE.sql) y falta ejecutarlos en la RDS. El script añade además `SELECT` sobre la columna clave, necesario para `UPDATE ... WHERE`, y limita al Técnico a las columnas de la pieza.

## 5. Tarea 2: roles y usuarios

Script: [`sql/02_roles_y_usuarios.sql`](sql/02_roles_y_usuarios.sql). Cada usuario tiene un host concreto y ninguna contraseña figura en el repositorio.

![crear roles](capturas/33_crear_roles.png)

![crear usuarios](capturas/38_crear_usuarios.png)

![asignar roles](capturas/39_asignar_roles.png)

![roles por defecto](capturas/40_roles_por_defecto.png)

Concesión de permisos a los roles (requiere las vistas del apartado 6):

![grant rrhh](capturas/34_grant_rrhh.png)

![grant comercial](capturas/35_grant_comercial.png)

![grant tecnico](capturas/36_grant_tecnico.png)

![grant direccion](capturas/37_grant_direccion.png)

`SHOW GRANTS` de roles y usuarios:

![show grants roles](capturas/41_show_grants_roles.png)

![show grants usuarios](capturas/42_show_grants_usuarios.png)

## 6. Tarea 3: vistas por función

Script: [`sql/03_vistas_y_permisos.sql`](sql/03_vistas_y_permisos.sql)

### `vista_rrhh_empleados`
Une `empleado` y `departamento`. Muestra nombre, puesto, departamento, salario y antigüedad en años, calculada con `TIMESTAMPDIFF(YEAR, fecha_alta, CURDATE())`. Oculta DNI, email, teléfono e IBAN.

![v rrhh](capturas/43_v_rrhh.png)

![conexion ruben](capturas/48_conexion_ruben.png)

![v rrhh contenido](capturas/49_v_rrhh_contenido.png)

### `vista_comercial_clientes`
Muestra nombre, email y teléfono de cada cliente junto al nombre, email y teléfono del empleado que lo atiende. Oculta NIF, dirección, forma de pago y los datos laborales del empleado.

![v comercial](capturas/44_v_comercial.png)

![v comercial contenido](capturas/56_v_comercial_contenido.png)

### `vista_tecnico_solicitudes`
Muestra la fecha, la pieza, el material, las dimensiones, la cantidad y el estado. Oculta el cliente, el empleado y el importe.

![v tecnico](capturas/45_v_tecnico.png)

### `vista_direccion_departamentos`
Muestra el número de empleados y el salario medio de cada departamento, sin salarios individuales. El `LEFT JOIN` incluye los departamentos sin empleados.

![v dir departamentos](capturas/46_v_dir_departamentos.png)

### `vista_direccion_importes`
Muestra el número de solicitudes y el importe total por mes. Suma todas las solicitudes, sea cual sea su estado.

![v dir importes](capturas/47_v_dir_importes.png)

> **Pendiente:** capturas del contenido de la vista técnica y de las dos de dirección.

### Accesos denegados a las tablas originales

![denegado tablas rrhh](capturas/50_denegado_tablas_rrhh.png)

> **Pendiente:** repetir la prueba con los usuarios de Comercial, Técnico y Dirección.

### Pregunta: ¿por qué las vistas son una capa de seguridad?
Porque cada función ve solo las columnas, o los datos agregados, que necesita, y no tiene permiso de lectura sobre las tablas originales.

### Pregunta: ¿qué significa `SQL SECURITY DEFINER`?
La vista se ejecuta con los privilegios de quien la definió (aquí, el usuario maestro) y no con los de quien la consulta. Al usuario le basta `SELECT` sobre la vista. Es el valor por defecto en MySQL, por eso no aparece escrito en el `CREATE VIEW`.

## 7. Tarea 4: cambios de puesto y bajas

Script: [`sql/05_cambios_y_bajas.sql`](sql/05_cambios_y_bajas.sql)

### 7.1 Cambio de puesto: `ruben` pasa de RR. HH. a Comercial
`SHOW GRANTS` antes, cambio de rol y `SHOW GRANTS` después:

![cambio grants antes](capturas/51_cambio_grants_antes.png)

![cambio revoke](capturas/52_cambio_revoke.png)

![cambio grant](capturas/53_cambio_grant.png)

![cambio default role](capturas/54_cambio_default_role.png)

![cambio grants despues](capturas/55_cambio_grants_despues.png)

Ya puede consultar la vista comercial y no la de recursos humanos:

![v comercial contenido](capturas/56_v_comercial_contenido.png)

![denegado vista rrhh](capturas/57_denegado_vista_rrhh.png)

### 7.2 Baja de `generico`
Primero se comprueban sus permisos y se bloquea la cuenta. Los permisos siguen registrados.

![baja grants antes](capturas/58_baja_grants_antes.png)

![baja lock](capturas/59_baja_lock.png)

![baja grants bloqueada](capturas/60_baja_grants_bloqueada.png)

> **Pendiente:** captura del intento de conexión rechazado con la cuenta bloqueada (antes del `DROP USER`).

Después se elimina y se comprueba que ya no existe:

![baja drop](capturas/61_baja_drop.png)

![baja comprobacion](capturas/62_baja_comprobacion.png)

### Pregunta: ¿por qué bloquear antes de eliminar?
El bloqueo corta las nuevas conexiones y conserva la cuenta y sus permisos. Así se puede revisar qué tenía asignado o reactivarla (`ACCOUNT UNLOCK`) si la persona vuelve. `DROP USER` es definitivo y, después, `SHOW GRANTS` ya no puede consultarse.

La baja afecta a la cuenta de MySQL, no a la fila de `empleado`. Borrar esa fila eliminaría en cascada sus clientes y solicitudes (`ON DELETE CASCADE`).

## 8. Tarea 5: comprobaciones de usuarios y contraseñas

### Hosts
![mysql user hosts](capturas/77_mysql_user_hosts.png)

Los usuarios de la empresa tienen un host concreto. Con `%` aparecen la cuenta maestra, `rds_superuser_role` (propio de RDS) y los cuatro roles, que no tienen contraseña, están bloqueados y no sirven para conectarse.

### Privilegios
Ningún usuario de la empresa tiene `ALL PRIVILEGES` ni `WITH GRANT OPTION`.

![privilegios usuarios](capturas/78_privilegios_usuarios.png)

### Contraseñas
Los scripts usan marcadores `<CONTRASEÑA_...>` y las contraseñas de las capturas están ocultas.

![grep contrasenas](capturas/79_grep_contrasenas.png)

## 9. Configuración de red de la RDS

La instancia tiene **Accesible públicamente: No**.

![red rds resumen](capturas/63_red_rds_resumen.png)

![red acceso publico no](capturas/64_red_acceso_publico_no.png)

La regla de entrada se editó para limitar el origen:

![red sg edicion](capturas/65_red_sg_edicion.png)

> **Pendiente de corregir:** esta captura es la pantalla de edición (no demuestra que se guardara) y usa una IP pública. Dentro de la VPC, la máquina de administración llega a la RDS con su IP privada. El 3306 de la RDS debe admitir como origen `10.4.30.111/32` o el grupo de seguridad propio de la máquina de administración, en un grupo distinto del que usa la EC2. Además, el grupo de subredes usado incluye cuatro subredes, y debe contener solo las dos privadas.

### Servidor web
Se crea un servidor web con Nginx, con un grupo de seguridad propio (SSH, HTTP y HTTPS).

![web ami](capturas/66_web_ami.png)

![web red](capturas/67_web_red.png)

![web sg nombre](capturas/68_web_sg_nombre.png)

![web sg reglas](capturas/69_web_sg_reglas.png)

![web lanzar](capturas/70_web_lanzar.png)

![web en ejecucion](capturas/71_web_en_ejecucion.png)

![web ssh](capturas/72_web_ssh.png)

![web apt update](capturas/73_web_apt_update.png)

![web nginx](capturas/74_web_nginx.png)

![web nginx status](capturas/75_web_nginx_status.png)

![web navegador](capturas/76_web_navegador.png)

Desde él, la conexión a la RDS debe fallar:

```bash
nc -vz -w 5 <ENDPOINT_RDS> 3306
```

> **Pendiente:** captura del fallo de conexión desde el servidor web.
