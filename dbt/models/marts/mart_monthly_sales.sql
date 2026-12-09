{{ config(materialized='view') }}

SELECT
    DATE_TRUNC('MONTH', sales_date)::DATE AS sales_month,

    CASE
        WHEN sales_date IS NULL THEN 'Unknown'
        ELSE 'Known'
    END AS date_status,

    COUNT(*) AS sales_count,
    COUNT(DISTINCT customer_id) AS customer_count,
    SUM(quantity) AS units_sold,

    SUM(estimated_gross_revenue) AS estimated_gross_revenue,
    SUM(estimated_discount_amount) AS estimated_discount,
    SUM(estimated_net_revenue) AS estimated_net_revenue

FROM {{ ref('fact_sales') }}

GROUP BY sales_month, date_status