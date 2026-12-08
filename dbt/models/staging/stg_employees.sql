SELECT
    TRY_TO_NUMBER(employeeid) AS employee_id,
    TRIM(firstname) AS first_name,
    NULLIF(UPPER(TRIM(middleinitial)), 'NULL') AS middle_initial,
    TRIM(lastname) AS last_name,
    TRY_TO_TIMESTAMP_NTZ(birthdate)::DATE AS birth_date,

    CASE UPPER(TRIM(gender))
        WHEN 'M' THEN 'Male'
        WHEN 'F' THEN 'Female'
        ELSE NULL
    END AS gender,

    TRY_TO_NUMBER(cityid) AS city_id,
    TRY_TO_TIMESTAMP_NTZ(hiredate)::DATE AS hire_date
FROM {{ source('retail_raw', 'employees') }}