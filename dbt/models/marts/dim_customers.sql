SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    ci.city_name,
    ci.zip_code,
    co.country_name,
    co.country_code
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('stg_cities') }} ci
    ON c.city_id = ci.city_id
LEFT JOIN {{ ref('stg_countries') }} co
    ON ci.country_id = co.country_id