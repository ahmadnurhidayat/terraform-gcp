provider "google" {
  project = var.project_id
  region  = var.region
}

module "nat" {
  source = "../../../modules/cloud-nat"

  project_id  = var.project_id
  region      = var.region
  vpc_network = var.vpc_network

  router_name = var.router_name
  nat_name    = var.nat_name
  bgp_asn     = var.bgp_asn

  nat_ip_allocate_option             = var.nat_ip_allocate_option
  source_subnetwork_ip_ranges_to_nat = var.source_subnetwork_ip_ranges_to_nat
  subnetworks                        = var.subnetworks

  log_config_enable = var.log_config_enable
  log_config_filter = var.log_config_filter
}
