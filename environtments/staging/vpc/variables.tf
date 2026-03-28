variable "project_id" {}
variable "region" {}
variable "vpc_name" {}

variable "routing_mode" {
  default = "REGIONAL"
}

variable "mtu" {
  type    = number
  default = 1460
}

variable "subnets" {
  type = map(object({
    region                = string
    cidr                  = string
    private_google_access = optional(bool, true)
    secondary_ranges = optional(list(object({
      range_name = string
      cidr       = string
    })), [])
  }))
}

variable "enable_shared_vpc_host" {
  type    = bool
  default = false
}

variable "shared_vpc_service_projects" {
  type    = list(string)
  default = []
}
