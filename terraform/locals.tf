# Locals for constructing database connection string

locals {
  database_url = "postgresql://${google_sql_user.db_user.name}:${var.db_password}@//cloudsql/${google_sql_database_instance.postgres_instance.connection_name}/tradeguard"
}
