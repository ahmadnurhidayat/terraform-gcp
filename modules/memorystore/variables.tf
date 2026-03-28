variable "project_id" {}
variable "region" {}
variable "instance_name" {}
variable "authorized_network" {}

variable "display_name" {
  default = ""
}

variable "tier" {
  description = "BASIC or STANDARD_HA"
  type        = string
  default     = "STANDARD_HA"
  validation {
    condition     = contains(["BASIC", "STANDARD_HA"], var.tier)
    error_message = "Must be BASIC or STANDARD_HA."
  }
}

variable "memory_size_gb" {
  type    = number
  default = 1
}

variable "redis_version" {
  default = "REDIS_7_0"
}

variable "connect_mode" {
  default = "PRIVATE_SERVICE_ACCESS"
}

variable "reserved_ip_range" {
  default = null
}

variable "auth_enabled" {
  type    = bool
  default = true
}

variable "transit_encryption_mode" {
  default = "DISABLED"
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
