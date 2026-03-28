resource "google_redis_instance" "redis" {
  project                 = var.project_id
  region                  = var.region
  name                    = var.instance_name
  display_name            = var.display_name
  tier                    = var.tier
  memory_size_gb          = var.memory_size_gb
  redis_version           = var.redis_version
  authorized_network      = var.authorized_network
  connect_mode            = var.connect_mode
  reserved_ip_range       = var.reserved_ip_range
  auth_enabled            = var.auth_enabled
  transit_encryption_mode = var.transit_encryption_mode

  dynamic "maintenance_policy" {
    for_each = var.maintenance_day != null ? [1] : []
    content {
      weekly_maintenance_window {
        day = var.maintenance_day
        start_time {
          hours   = var.maintenance_hour
          minutes = 0
          seconds = 0
          nanos   = 0
        }
      }
    }
  }

  labels = var.labels
}
