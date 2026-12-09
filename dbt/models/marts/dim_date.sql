WITH dates AS (
    SELECT DISTINCT
        sales_date::DATE AS full_date
    FROM {{ ref('stg_sales') }}
    WHERE sales_date IS NOT NULL
)

SELECT
    TO_NUMBER(TO_CHAR(full_date, 'YYYYMMDD')) AS date_key,
    full_date,
    YEAR(full_date) AS year,
    QUARTER(full_date) AS quarter,
    MONTH(full_date) AS month,
    DAY(full_date) AS day
FROM dates

UNION ALL

SELECT
    0,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL