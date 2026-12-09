SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.gender,
    e.birth_date,
    e.hire_date,
    ci.city_name,
    co.country_name
FROM {{ ref('stg_employees') }} e
LEFT JOIN {{ ref('stg_cities') }} ci
    ON e.city_id = ci.city_id
LEFT JOIN {{ ref('stg_countries') }} co
    ON ci.country_id = co.country_id