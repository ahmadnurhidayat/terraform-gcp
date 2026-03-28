# Cloud SQL Module
# Supports both MySQL and PostgreSQL via the terraform-google-modules registry modules.

module "cloudsql" {
  source = var.database_type == "mysql" ? "terraform-google-modules/sql-db/google//modules/mysql" : "terraform-google-modules/sql-db/google//modules/postgresql"

  project_id       = var.project_id
  name             = var.instance_name
  database_version = var.database_version
  region           = var.region
  zone             = var.zone
  tier             = var.tier
  edition          = var.edition

  disk_autoresize       = var.disk_autoresize
  disk_autoresize_limit = var.disk_autoresize_limit
  disk_size             = var.disk_size
  disk_type             = var.disk_type

  deletion_protection  = var.deletion_protection
  random_instance_name = var.random_instance_name
  enable_default_db    = var.enable_default_db
  enable_default_user  = var.enable_default_user
  root_password        = var.root_password
  user_name            = var.user_name
  user_password        = var.user_password
  additional_users     = var.additional_users
  additional_databases = var.additional_databases

  ip_configuration = var.ip_configuration

  database_flags = var.database_flags
  user_labels    = var.labels

  backup_configuration = var.backup_configuration

  maintenance_window_day          = var.maintenance_window_day
  maintenance_window_hour         = var.maintenance_window_hour
  maintenance_window_update_track = var.maintenance_window_update_track

  insights_config = var.insights_config

  read_replicas = var.read_replicas
}
