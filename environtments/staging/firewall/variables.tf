variable "project_id" {}
variable "region" {}
variable "vpc_network" {}

variable "rules" {
  type = map(object({
    description = optional(string, "")
    direction   = optional(string, "INGRESS")
    priority    = optional(number, 1000)
    action      = string
    protocols = list(object({
      protocol = string
      ports    = optional(list(string), [])
    }))
    source_ranges           = optional(list(string))
    destination_ranges      = optional(list(string))
    source_tags             = optional(list(string))
    target_tags             = optional(list(string))
    source_service_accounts = optional(list(string))
    target_service_accounts = optional(list(string))
  }))
}
