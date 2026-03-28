variable "project_id" {}
variable "region" {}
variable "instance_name" {}
variable "display_name" {}
variable "authorized_network" {}
variable "tier" {}
variable "redis_version" {}
variable "connect_mode" {}
variable "transit_encryption_mode" {}

variable "memory_size_gb" {
  type    = number
  default = 1
}

variable "reserved_ip_range" {
  default = null
}

variable "auth_enabled" {
  type    = bool
  default = true
}

variable "maintenance_day" {
  default = null
}

variable "maintenance_hour" {
  type    = number
  default = 20
}

variable "labels" {
  type    = map(string)
  default = {}
}
