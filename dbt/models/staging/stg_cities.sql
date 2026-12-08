SELECT
    TRY_TO_NUMBER(cityid) AS city_id,
    TRIM(cityname) AS city_name,
    TRIM(zipcode) AS zip_code,
    TRY_TO_NUMBER(countryid) AS country_id
FROM {{ source('retail_raw', 'cities') }}