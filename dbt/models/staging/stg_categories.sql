SELECT
    TRY_TO_NUMBER(categoryid) AS category_id,
    TRIM(categoryname) AS category_name
FROM {{ source('retail_raw', 'categories') }}