# Variables for TradeGuard Analyzer Backend Infrastructure on GCP

variable "project_id" {
  type        = string
  description = "The GCP project ID where resources will be created"
}

variable "region" {
  type        = string
  description = "The GCP region for resource deployment"
  default     = "us-central1"
}

variable "cloud_run_image" {
  type        = string
  description = "Container image URI for the Express.js backend to deploy on Cloud Run"
}

variable "supabase_url" {
  type        = string
  description = "Supabase URL for backend integration"
  sensitive   = true
}

variable "clerk_api_key" {
  type        = string
  description = "Clerk API key for authentication service"
  sensitive   = true
}

variable "stripe_api_key" {
  type        = string
  description = "Stripe API key for payment processing"
  sensitive   = true
}

variable "openai_api_key" {
  type        = string
  description = "OpenAI API key for AI integration"
  sensitive   = true
}

variable "db_password" {
  type        = string
  description = "Password for the Cloud SQL database user"
  sensitive   = true
}
