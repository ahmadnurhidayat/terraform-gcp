provider "google" {
  project = var.project_id
  region  = var.region
}

module "redis" {
  source = "../../../modules/memorystore"

  project_id         = var.project_id
  region             = var.region
  instance_name      = var.instance_name
  display_name       = var.display_name
  authorized_network = var.authorized_network

  tier              = var.tier
  memory_size_gb    = var.memory_size_gb
  redis_version     = var.redis_version
  connect_mode      = var.connect_mode
  reserved_ip_range = var.reserved_ip_range

  auth_enabled            = var.auth_enabled
  transit_encryption_mode = var.transit_encryption_mode

  maintenance_day  = var.maintenance_day
  maintenance_hour = var.maintenance_hour

  labels = var.labels
}
