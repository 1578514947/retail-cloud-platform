SELECT
    TRY_TO_NUMBER(countryid) AS country_id,
    TRIM(countryname) AS country_name,
    UPPER(TRIM(countrycode)) AS country_code
FROM {{ source('retail_raw', 'countries') }}