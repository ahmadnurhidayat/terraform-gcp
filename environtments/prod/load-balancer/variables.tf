variable "project_id" {}
variable "region" { default = null }
variable "name" {}
variable "port_name" {}
variable "health_check_path" {}

variable "scope" {
  default = "global" # global or regional
}

# Regional LB only
variable "network" { default = null }
variable "subnetwork" { default = null }
variable "regional_port_range" { default = "443" }

variable "managed_ssl_domains" {
  type    = list(string)
  default = []
}

variable "ssl_certificate_ids" {
  type    = list(string)
  default = []
}

variable "health_check_port" {
  type    = number
  default = 80
}

variable "security_policy" {
  default = null
}

variable "backends" {
  type    = list(any)
  default = []
}
