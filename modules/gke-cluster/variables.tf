variable "project_id" {}
variable "region" {}
variable "cluster_name" {}
variable "cluster_version" {}

# Network
variable "vpc_network" {}
variable "host_project_id" {}
variable "subnet" {}
variable "cluster_secondary_range_name" {}
variable "services_secondary_range_name" {}

# Cluster config
variable "enable_network_policy" {
  type    = bool
  default = true
}

variable "enable_private_nodes" {
  type    = bool
  default = true
}

variable "release_channel" {
  type    = string
  default = "REGULAR"
}

# Node pools
variable "max_pods_per_node" {
  type    = number
  default = 110
}

variable "node_pools" {
  type = list(object({
    name         = string
    machine_type = string
    min_node     = number
    max_node     = number
    preemptible  = optional(bool, false)
    spot         = optional(bool, false)
    disk_size_gb = optional(number, 100)
    disk_type    = optional(string, "pd-standard")
    image_type   = optional(string, "COS_CONTAINERD")
    labels       = optional(map(string), {})
  }))
  default = []
}

variable "service_account_email" {
  default = ""
}

variable "node_pool_auto_repair" {
  type    = bool
  default = true
}

variable "node_pool_auto_upgrade" {
  type    = bool
  default = false
}
