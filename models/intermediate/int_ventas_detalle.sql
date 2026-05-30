WITH ventas AS (
    SELECT * FROM {{ ref('stg_ventas') }}
),
productos AS (
    SELECT * FROM {{ ref('stg_productos') }}
),
clientes AS (
    SELECT * FROM {{ ref('stg_clientes') }}
),
joined AS (
    SELECT
        v.venta_id,
        v.fecha_venta,
        v.cantidad,
        v.precio_unitario,
        v.descuento,
        v.monto_total,
        v.canal,
        p.nombre_producto,
        p.categoria,
        p.margen_unitario,
        c.nombre_completo,
        c.ciudad,
        c.segmento_cliente
    FROM ventas v
    LEFT JOIN productos p ON v.producto_id = p.producto_id
    LEFT JOIN clientes  c ON v.cliente_id  = c.cliente_id
)
SELECT * FROM joined