# TradeGuard Analyzer Backend Infrastructure

This Terraform configuration deploys the backend infrastructure for the TradeGuard Analyzer application on Google Cloud Platform (GCP).

## Components

- Cloud Run service running an Express.js backend
- Cloud SQL PostgreSQL instance
- Cloud SQL user
- Cloud Storage bucket for trade documents
- Service account with appropriate IAM roles

## Usage

1. Set the required variables such as `project_id`, `cloud_run_image`, and sensitive API keys.
2. Run `terraform init` to initialize the configuration.
3. Run `terraform apply` to deploy the infrastructure.

## Variables

Refer to `variables.tf` for all configurable inputs including project ID, region, container image, and API keys.

## Outputs

- `cloud_run_service_url`: URL of the deployed Cloud Run service
- `cloud_sql_instance_connection_name`: Connection name for the Cloud SQL instance
- `storage_bucket_name`: Name of the Cloud Storage bucket
- `backend_service_account_email`: Email of the backend service account

## Notes

- Sensitive values like API keys and database passwords should be provided securely and are marked sensitive in variables.
- The Cloud SQL instance uses a small tier suitable for development or testing.
- The storage bucket is configured with uniform access and force destroy enabled for easy cleanup.
