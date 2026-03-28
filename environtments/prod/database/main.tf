provider "google" {
  project = var.project_id
  region  = var.region
}

module "database" {
  source = "../../../modules/cloudsql"

  project_id       = var.project_id
  region           = var.region
  zone             = var.zone
  instance_name    = var.instance_name
  database_version = var.database_version
  database_type    = var.database_type
  tier             = var.tier

  deletion_protection = true # always true in prod
  root_password       = var.root_password
  user_name           = var.user_name
  user_password       = var.user_password
  additional_users    = var.additional_users

  ip_configuration = {
    ipv4_enabled    = false
    private_network = var.vpc_self_link
  }

  database_flags = var.database_flags

  labels = { environment = "prod", managed-by = "terraform" }
}
