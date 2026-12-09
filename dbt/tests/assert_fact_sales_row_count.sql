WITH staging AS (
    SELECT COUNT(*) AS row_count
    FROM {{ ref('stg_sales') }}
),

fact AS (
    SELECT COUNT(*) AS row_count
    FROM {{ ref('fact_sales') }}
)

SELECT
    staging.row_count AS staging_count,
    fact.row_count AS fact_count
FROM staging
CROSS JOIN fact
WHERE staging.row_count != fact.row_count