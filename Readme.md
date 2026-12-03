
# Tienda de Instrumentos Musicales

## Descripcion del proyecto

Este proyecto consiste en el diseño y desarrollo de una
base de datos relacional utilizando PostgreSQL 17.

El sistema permite administrar una tienda de instrumentos
musicales, registrando clientes, productos y ventas.

## Tecnologias utilizadas

- PostgreSQL 17
- pgAdmin 4
- SQL
- GitHub

## Estructura de la base de datos

El proyecto contiene tres tablas principales:

- clientes: almacena los datos de los clientes.
- productos: registra los instrumentos musicales
  disponibles y sus precios.
- ventas: registra las operaciones comerciales,
  relacionando clientes y productos.

## Archivos del proyecto

- schema.sql: creacion de tablas y relaciones.
- data.sql: insercion de datos de prueba.
- queries.sql: consultas para analizar el negocio.

## Preguntas de negocio resueltas

1. ¿Que productos fueron vendidos y a que clientes?
2. ¿Que productos nunca registraron ventas?
3. ¿Cuanto dinero genero cada categoria?
4. ¿Que clientes realizaron mayores compras?
5. ¿Cual es el importe total de cada venta?

## Como ejecutar el proyecto

### Mediante pgAdmin 4

1. Crear una base de datos nueva.
2. Abrir Query Tool.
3. Ejecutar schema.sql.
4. Ejecutar data.sql.
5. Ejecutar queries.sql para visualizar los resultados.

### Mediante psql

Ejecutar los siguientes comandos:

\i schema.sql
\i data.sql
\i queries.sql

## Autor

Proyecto final de Base de Datos.
PostgreSQL 17.
