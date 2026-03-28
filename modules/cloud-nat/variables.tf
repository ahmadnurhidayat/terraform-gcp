variable "project_id" {}
variable "region" {}
variable "vpc_network" {}
variable "router_name" {}
variable "nat_name" {}

variable "bgp_asn" {
  type    = number
  default = 64514
}

variable "nat_ip_allocate_option" {
  default = "AUTO_ONLY"
}

variable "source_subnetwork_ip_ranges_to_nat" {
  default = "ALL_SUBNETWORKS_ALL_IP_RANGES"
}

variable "subnetworks" {
  type = list(object({
    name                    = string
    source_ip_ranges_to_nat = list(string)
  }))
  default = []
}

variable "log_config_enable" {
  type    = bool
  default = true
}

variable "log_config_filter" {
  default = "ERRORS_ONLY"
}
