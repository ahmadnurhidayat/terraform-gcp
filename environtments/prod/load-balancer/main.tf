provider "google" {
  project = var.project_id
  region  = var.region
}

module "lb" {
  source = "../../../modules/load-balancer"

  project_id          = var.project_id
  region              = var.region
  scope               = var.scope
  name                = var.name
  managed_ssl_domains = var.managed_ssl_domains
  ssl_certificate_ids = var.ssl_certificate_ids
  health_check_port   = var.health_check_port
  health_check_path   = var.health_check_path
  port_name           = var.port_name
  security_policy     = var.security_policy
  backends            = var.backends

  # Regional LB only (ignored when scope = "global")
  network             = var.network
  subnetwork          = var.subnetwork
  regional_port_range = var.regional_port_range
}
