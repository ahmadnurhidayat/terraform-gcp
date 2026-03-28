provider "google" {
  project = var.project_id
  region  = var.region
}

module "firewall" {
  source = "../../../modules/firewall"

  project_id  = var.project_id
  vpc_network = var.vpc_network
  rules       = var.rules
}
