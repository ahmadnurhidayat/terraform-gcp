provider "google" {
  project = var.project_id
  region  = var.region
}

module "vpc" {
  source = "../../../modules/vpc"

  project_id = var.project_id
  vpc_name   = var.vpc_name

  routing_mode = var.routing_mode
  mtu          = var.mtu
  subnets      = var.subnets

  enable_shared_vpc_host      = var.enable_shared_vpc_host
  shared_vpc_service_projects = var.shared_vpc_service_projects
}
