provider "google" {
  project = var.project_id
  region  = var.region
}

module "dns" {
  source = "../../../modules/dns-records"

  project_id   = var.project_id
  managed_zone = var.managed_zone
  dns_name     = var.dns_name

  records = var.records
}
