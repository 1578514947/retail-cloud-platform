SELECT
    p.product_id,
    p.product_name,
    p.price AS unit_price,
    c.category_name,
    p.product_class,
    p.resistant,
    p.is_allergic,
    p.vitality_days,
    p.modified_at
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('stg_categories') }} c
    ON p.category_id = c.category_id