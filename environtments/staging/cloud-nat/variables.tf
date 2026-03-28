variable "project_id" {}
variable "region" {}
variable "vpc_network" {}
variable "router_name" {}
variable "nat_name" {}
variable "nat_ip_allocate_option" {}
variable "source_subnetwork_ip_ranges_to_nat" {}
variable "log_config_filter" {}

variable "bgp_asn" {
  type    = number
  default = 64514
}

variable "subnetworks" {
  type    = list(any)
  default = []
}

variable "log_config_enable" {
  type    = bool
  default = true
}
