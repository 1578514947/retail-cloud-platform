# Retail Cloud Data Engineering Platform

An end-to-end cloud ELT platform processing 6.76 million simulated retail sales records, from cloud ingestion to analytics-ready dimensional data models.

## Tech Stack

AWS S3 | Snowflake | Python | dbt | Apache Airflow | Docker | GitHub Actions

## Architecture

```mermaid
flowchart TD
    S3[AWS S3] --> RAW[Snowflake RAW]
    RAW --> STG[dbt STAGING]
    STG --> MARTS[Snowflake MARTS]
    AF[Airflow + Docker] -. Orchestration .-> RAW
    AF -. Orchestration .-> STG
    GH[GitHub Actions] --> REG[Container Registry]
```

## Key Features

- Secure cross-account AWS S3 integration using IAM roles and Snowflake storage integration.
- Automated Python ingestion with file-level duplicate prevention.
- 13 dbt models and 41 automated data quality tests.
- Star schema with four dimension tables and an incremental sales fact table.
- Airflow orchestration with scheduled execution, task dependencies, retries, and logging.
- Docker-based reproducible runtime environment.
- GitHub Actions for automated code validation and container image delivery.
- Role-based access control, RSA key-pair authentication, and warehouse cost monitoring.

## Data Architecture

| Layer | Description |
|---|---|
| RAW | Seven original source tables |
| STAGING | Seven cleaned and standardized views |
| MARTS | Four dimensions, incremental fact table, and monthly sales mart |

## Data Quality

Identified 67,526 missing sales timestamps (~1% of the dataset). Preserved affected records through warning-level validation and an unknown date dimension member.

Implemented uniqueness, non-null, referential integrity, and row-count reconciliation tests.

## Design Limitations

The source dataset is simulated and static. Incremental loading assumes append-only sales records. Revenue is estimated using available product prices.

Airflow runs locally in Docker. CI/CD performs static validation and runtime image delivery rather than production deployment.

