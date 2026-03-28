provider "google" {
  project = var.project_id
}

module "monitoring" {
  source = "../../../modules/monitoring"

  project_id            = var.project_id
  notification_channels = var.notification_channels
  alert_policies        = var.alert_policies
  uptime_checks         = var.uptime_checks
}
