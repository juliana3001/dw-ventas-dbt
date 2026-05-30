WITH ventas_detalle AS (
    SELECT * FROM {{ ref('int_ventas_detalle') }}
)
SELECT
    venta_id,
    fecha_venta,
    YEAR(fecha_venta)  AS anio,
    MONTH(fecha_venta) AS mes,
    DAY(fecha_venta)   AS dia,
    nombre_producto,
    categoria,
    nombre_completo    AS cliente,
    ciudad,
    segmento_cliente,
    canal,
    cantidad,
    monto_total,
    monto_total / NULLIF(cantidad, 0) AS precio_promedio_unitario
FROM ventas_detalle