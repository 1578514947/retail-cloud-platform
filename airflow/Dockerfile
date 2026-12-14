FROM apache/airflow:3.1.8-python3.11
LABEL org.opencontainers.image.source="https://github.com/1578514947/retail-cloud-platform"
RUN umask 0002 && \
    python -m venv /opt/airflow/dbt-venv && \
    /opt/airflow/dbt-venv/bin/pip install --no-cache-dir \
        "dbt-core==1.13.0b1" \
        "dbt-snowflake==1.12.6" && \
    mkdir -p /opt/airflow/state && \
    chmod 770 /opt/airflow/state