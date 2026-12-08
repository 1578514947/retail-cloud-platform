SELECT
    TRY_TO_NUMBER(productid) AS product_id,
    TRIM(productname) AS product_name,
    TRY_TO_DECIMAL(price, 18, 4) AS price,
    TRY_TO_NUMBER(categoryid) AS category_id,
    INITCAP(TRIM(class)) AS product_class,
    TRY_TO_TIMESTAMP_NTZ(modifydate) AS modified_at,
    INITCAP(TRIM(resistant)) AS resistant,
    TRY_TO_BOOLEAN(isallergic) AS is_allergic,
    TRY_TO_NUMBER(vitalitydays) AS vitality_days
FROM {{ source('retail_raw', 'products') }}