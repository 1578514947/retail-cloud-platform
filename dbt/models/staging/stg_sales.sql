SELECT
    TRY_TO_NUMBER(salesid) AS sales_id,
    TRY_TO_NUMBER(salespersonid) AS sales_person_id,
    TRY_TO_NUMBER(customerid) AS customer_id,
    TRY_TO_NUMBER(productid) AS product_id,
    TRY_TO_NUMBER(quantity) AS quantity,
    TRY_TO_DECIMAL(discount, 10, 4) AS discount,
    TRY_TO_DECIMAL(totalprice, 18, 4) AS source_total_price,
    TRY_TO_TIMESTAMP_NTZ(salesdate) AS sales_date,
    TRIM(transactionnumber) AS transaction_number
FROM {{ source('retail_raw', 'sales') }}