variable "project_id" {}
variable "name" {}

variable "scope" {
  description = "global = external HTTPS LB, regional = internal HTTPS LB"
  type        = string
  default     = "global"
  validation {
    condition     = contains(["global", "regional"], var.scope)
    error_message = "Must be global or regional."
  }
}

# Required for scope = "regional"
variable "region" {
  default = null
}

variable "network" {
  description = "VPC network self_link. Required for regional scope."
  default     = null
}

variable "subnetwork" {
  description = "Subnetwork self_link. Required for regional scope."
  default     = null
}

variable "regional_port_range" {
  description = "Port range for the regional forwarding rule."
  default     = "80"
}

# SSL — global scope only
variable "managed_ssl_domains" {
  type    = list(string)
  default = []
}

variable "ssl_certificate_ids" {
  type    = list(string)
  default = []
}

# Health check
variable "health_check_port" {
  type    = number
  default = 80
}

variable "health_check_path" {
  default = "/healthz"
}

variable "port_name" {
  default = "http"
}

# Cloud Armor — global scope only
variable "security_policy" {
  default = null
}

variable "backends" {
  type = list(object({
    group           = string
    balancing_mode  = optional(string, "UTILIZATION")
    capacity_scaler = optional(number, 1.0)
  }))
}
