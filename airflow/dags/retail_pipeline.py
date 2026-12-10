from datetime import timedelta

import pendulum
from airflow.sdk import DAG
from airflow.providers.standard.operators.bash import BashOperator


with DAG(
    dag_id="retail_elt_pipeline",
    description="End-to-end retail cloud ELT pipeline",
    start_date=pendulum.datetime(
        2026, 12, 1, tz="America/New_York"
    ),
    schedule="0 9 * * *",
    catchup=False,
    max_active_runs=1,
    default_args={
        "retries": 1,
        "retry_delay": timedelta(minutes=2)
    },
    tags=["retail", "snowflake", "dbt"]
) as dag:

    ingest_raw_data = BashOperator(
        task_id="ingest_raw_data",
        bash_command=(
            "/opt/airflow/dbt-venv/bin/python "
            "/opt/retail/ingestion/load_raw.py"
        )
    )

    dbt_build = BashOperator(
        task_id="dbt_build",
        bash_command=(
            "/opt/airflow/dbt-venv/bin/dbt build "
            "--project-dir /opt/retail/dbt "
            "--profiles-dir /home/airflow/.dbt"
        )
    )

    ingest_raw_data >> dbt_build