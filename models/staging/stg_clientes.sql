WITH source AS (
    SELECT * FROM {{ source('raw', 'raw_clientes') }}
),
renamed AS (
    SELECT
        CLIENTE_ID                AS cliente_id,
        NOMBRE || ' ' || APELLIDO AS nombre_completo,
        EMAIL                     AS email,
        CIUDAD                    AS ciudad,
        PAIS                      AS pais,
        SEGMENTO                  AS segmento_cliente,
        FECHA_REGISTRO            AS fecha_registro,
        ACTIVO                    AS es_activo
    FROM source
    WHERE ACTIVO = TRUE
)
SELECT * FROM renamed