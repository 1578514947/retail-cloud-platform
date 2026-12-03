# AWS RCP Exception

## Issue
Snowflake failed to assume the AWS IAM role due to
an organization-level Resource Control Policy (RCP).

## Resolution
Activated AWS Advanced Features and configured a
resource-specific exception for RetailSnowflakeS3Role.

## Security
- Restricted trust to the Snowflake IAM identity.
- Required an external ID.
- Maintained read-only S3 permissions.
- Preserved organization-level security controls.