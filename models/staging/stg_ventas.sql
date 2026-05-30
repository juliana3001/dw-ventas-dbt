WITH source AS (
    SELECT * FROM {{ source('raw', 'raw_ventas') }}
),
renamed AS (
    SELECT
        VENTA_ID        AS venta_id,
        FECHA           AS fecha_venta,
        CLIENTE_ID      AS cliente_id,
        PRODUCTO_ID     AS producto_id,
        CANTIDAD        AS cantidad,
        PRECIO_UNITARIO AS precio_unitario,
        DESCUENTO       AS descuento,
        UPPER(CANAL)    AS canal,
        (CANTIDAD * PRECIO_UNITARIO) - DESCUENTO AS monto_total
    FROM source
    WHERE VENTA_ID IS NOT NULL
)
SELECT * FROM renamed