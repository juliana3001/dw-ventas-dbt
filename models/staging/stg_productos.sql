WITH source AS (
    SELECT * FROM {{ source('raw', 'raw_productos') }}
),
renamed AS (
    SELECT
        PRODUCTO_ID  AS producto_id,
        NOMBRE       AS nombre_producto,
        CATEGORIA    AS categoria,
        SUBCATEGORIA AS subcategoria,
        MARCA        AS marca,
        COSTO        AS costo,
        PRECIO_LISTA AS precio_lista,
        STOCK_ACTUAL AS stock_actual,
        PRECIO_LISTA - COSTO AS margen_unitario
    FROM source
)
SELECT * FROM renamed