SELECT
    TRY_TO_NUMBER(customerid) AS customer_id,
    TRIM(firstname) AS first_name,
    NULLIF(UPPER(TRIM(middleinitial)), 'NULL') AS middle_initial,
    TRIM(lastname) AS last_name,
    TRY_TO_NUMBER(cityid) AS city_id,
    TRIM(address) AS address
FROM {{ source('retail_raw', 'customers') }}