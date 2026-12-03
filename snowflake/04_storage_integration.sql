--Data reading from AWS S3 cloud database
USE ROLE ACCOUNTADMIN;

CREATE STORAGE INTEGRATION IF NOT EXISTS RETAIL_S3_INT
    TYPE = EXTERNAL_STAGE
    STORAGE_PROVIDER = 'S3'
    ENABLED = TRUE
    STORAGE_AWS_ROLE_ARN =
        'arn:aws:iam::532987109184:role/RetailSnowflakeS3Role'
    STORAGE_ALLOWED_LOCATIONS =
        ('s3://retail-cloud-platform/raw/');

-- Check my snowflake IAM user info and update to AWS IAM role controller to let it allow accessing the data
DESC INTEGRATION RETAIL_S3_INT;



--Execution
USE ROLE ACCOUNTADMIN;

GRANT USAGE ON INTEGRATION RETAIL_S3_INT
TO ROLE SYSADMIN;

USE ROLE SYSADMIN



USE ROLE ACCOUNTADMIN;

SELECT SYSTEM$VALIDATE_STORAGE_INTEGRATION(
    'RETAIL_S3_INT',
    's3://retail-cloud-platform/raw/',
    'categories.csv',
    'list'
);