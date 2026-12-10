import os
import snowflake.connector

tables = [
    "countries",
    "cities",
    "customers",
    "employees",
    "categories",
    "products",
    "sales"
]

with snowflake.connector.connect(
    account=os.environ["SNOWFLAKE_ACCOUNT"],
    user="RETAIL_DBT_USER",
    role="RETAIL_INGEST_ROLE",
    warehouse="RETAIL_WH",
    database="RETAIL_DW",
    schema="RAW",
    authenticator="SNOWFLAKE_JWT",
    private_key_file="/home/airflow/.dbt/retail_dbt.p8",
    private_key_file_pwd=os.environ["DBT_ENV_SECRET_KEY_PASSPHRASE"],
    autocommit=True
) as conn:

    with conn.cursor() as cur:

        cur.execute("USE SECONDARY ROLES NONE")

        for table in tables:

            if table == "sales":
                file_selection = (
                    "PATTERN = '(^|.*/)sales(_[^/]+)?[.]csv([.]gz)?$'"
                )
            else:
                file_selection = f"FILES = ('{table}.csv')"

            sql = f"""
                COPY INTO RETAIL_DW.RAW.{table}
                FROM @RETAIL_DW.RAW.RETAIL_S3_STAGE
                {file_selection}
                ON_ERROR = 'ABORT_STATEMENT'
                FORCE = FALSE
            """

            cur.execute(sql)
            print(f"{table}: {cur.fetchall()}")