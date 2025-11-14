# Terraform configuration for TradeGuard Analyzer Backend Infrastructure on GCP

terraform {
  required_version = ">= 1.3.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Cloud Run Service for Express.js Backend
resource "google_cloud_run_service" "express_backend" {
  name     = "express-backend"
  location = var.region

  template {
    spec {
      containers {
        image = var.cloud_run_image

        env {
          name  = "NODE_ENV"
          value = "production"
        }

        # Placeholder environment variables, to be replaced with secrets later
        env {
          name  = "SUPABASE_URL"
          value = var.supabase_url
        }

        env {
          name  = "CLERK_API_KEY"
          value = var.clerk_api_key
        }

        env {
          name  = "STRIPE_API_KEY"
          value = var.stripe_api_key
        }

        env {
          name  = "OPENAI_API_KEY"
          value = var.openai_api_key
        }

        env {
          name  = "DATABASE_URL"
          value = local.database_url
        }
      }

      service_account_name = google_service_account.backend_service_account.email
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }
}

# IAM Binding to allow all authenticated users to invoke the Cloud Run service
resource "google_cloud_run_service_iam_binding" "invoker" {
  location = google_cloud_run_service.express_backend.location
  project  = var.project_id
  service  = google_cloud_run_service.express_backend.name

  role = "roles/run.invoker"
  members = [
    "allAuthenticatedUsers"
  ]
}

# Service Account for Cloud Run Backend
resource "google_service_account" "backend_service_account" {
  account_id   = "tradeguard-backend-sa"
  display_name = "TradeGuard Backend Service Account"
}

# Assign roles to the backend service account
resource "google_project_iam_member" "cloudsql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.backend_service_account.email}"
}

resource "google_project_iam_member" "secret_accessor" {
  project = var.project_id
  role    = "roles/secretmanager.secretAccessor"
  member  = "serviceAccount:${google_service_account.backend_service_account.email}"
}

resource "google_project_iam_member" "storage_object_admin" {
  project = var.project_id
  role    = "roles/storage.objectAdmin"
  member  = "serviceAccount:${google_service_account.backend_service_account.email}"
}

# Cloud SQL PostgreSQL instance
resource "google_sql_database_instance" "postgres_instance" {
  name             = "tradeguard-postgres-instance"
  database_version = "POSTGRES_14"
  region           = var.region

  settings {
    tier = "db-f1-micro"
  }
}

# Cloud SQL user
resource "google_sql_user" "db_user" {
  name     = "tradeguard_user"
  instance = google_sql_database_instance.postgres_instance.name
  password = var.db_password
}

# Cloud Storage bucket for trade documents
resource "google_storage_bucket" "tradeguard_files" {
  name                        = "tradeguard-files-${var.project_id}"
  location                    = var.region
  force_destroy               = true
  uniform_bucket_level_access = true
}

