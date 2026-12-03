-- CONSULTA 1: Detalle de ventas

SELECT
    v.id_venta,
    c.nombre,
    c.apellido,
    p.nombre AS producto,
    p.categoria,
    v.cantidad,
    p.precio,
    v.fecha
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos p
    ON v.id_producto = p.id_producto;}

-- CONSULTA 2: Productos sin ventas

SELECT
    p.id_producto,
    p.nombre,
    p.categoria
FROM productos p
LEFT JOIN ventas v
    ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;

-- CONSULTA 3: Ingresos por categoria

SELECT
    p.categoria,
    SUM(p.precio * v.cantidad) AS ingresos_totales
FROM ventas v
INNER JOIN productos p
    ON v.id_producto = p.id_producto
GROUP BY p.categoria
ORDER BY ingresos_totales DESC;

-- CONSULTA 4: Compras por cliente

SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    COUNT(v.id_venta) AS cantidad_compras,
    SUM(p.precio * v.cantidad) AS total_gastado
FROM clientes c
INNER JOIN ventas v
    ON c.id_cliente = v.id_cliente
INNER JOIN productos p
    ON v.id_producto = p.id_producto
GROUP BY
    c.id_cliente,
    c.nombre,
    c.apellido
ORDER BY total_gastado DESC;

-- CONSULTA 5: Analisis de ventas mediante CTE

WITH detalle_ventas AS (
    SELECT
        v.id_venta,
        c.nombre,
        c.apellido,
        p.nombre AS producto,
        v.cantidad,
        p.precio,
        (v.cantidad * p.precio) AS importe_total
    FROM ventas v
    INNER JOIN clientes c
        ON v.id_cliente = c.id_cliente
    INNER JOIN productos p
        ON v.id_producto = p.id_producto
)

SELECT
    id_venta,
    nombre,
    apellido,
    producto,
    cantidad,
    precio,
    importe_total
FROM detalle_ventas
ORDER BY importe_total DESC;
