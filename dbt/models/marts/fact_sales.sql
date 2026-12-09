{{ config(
    materialized='incremental',
    unique_key='sales_id',
    incremental_strategy='merge'
) }}

WITH sales AS (

    SELECT *
    FROM {{ ref('stg_sales') }} s

    {% if is_incremental() %}

    WHERE NOT EXISTS (
        SELECT 1
        FROM {{ this }} t
        WHERE t.sales_id = s.sales_id
    )

    {% endif %}
)

SELECT
    s.sales_id,
    s.customer_id,
    s.product_id,
    s.sales_person_id AS employee_id,

    COALESCE(
        TO_NUMBER(TO_CHAR(s.sales_date, 'YYYYMMDD')),
        0
    ) AS date_key,

    s.sales_date,
    s.transaction_number,
    s.quantity,
    s.discount,
    p.unit_price,

    s.quantity * p.unit_price AS estimated_gross_revenue,

    s.quantity * p.unit_price * s.discount
        AS estimated_discount_amount,

    s.quantity * p.unit_price * (1 - s.discount)
        AS estimated_net_revenue,

    s.source_total_price

FROM sales s
LEFT JOIN {{ ref('dim_products') }} p
    ON s.product_id = p.product_id