# Outputs for TradeGuard Analyzer Backend Infrastructure on GCP

output "cloud_run_service_url" {
  description = "URL of the deployed Cloud Run Express.js backend service"
  value       = google_cloud_run_service.express_backend.status[0].url
}

output "cloud_sql_instance_connection_name" {
  description = "Connection name for the Cloud SQL PostgreSQL instance"
  value       = google_sql_database_instance.postgres_instance.connection_name
}

output "storage_bucket_name" {
  description = "Name of the Cloud Storage bucket for trade documents"
  value       = google_storage_bucket.tradeguard_files.name
}

output "backend_service_account_email" {
  description = "Email of the backend service account"
  value       = google_service_account.backend_service_account.email
}
