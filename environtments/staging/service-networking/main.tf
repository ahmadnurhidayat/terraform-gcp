provider "google" {
  project = var.project_id
}

module "svc_networking" {
  source = "../../../modules/service-networking"

  project_id    = var.project_id
  vpc_self_link = var.vpc_self_link
  address_name  = var.address_name
  prefix_length = var.prefix_length
}
