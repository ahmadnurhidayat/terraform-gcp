variable "project_id" {}
variable "vpc_network" {}

variable "rules" {
  type = map(object({
    description = optional(string, "")
    direction   = optional(string, "INGRESS") # INGRESS or EGRESS
    priority    = optional(number, 1000)
    action      = string # allow or deny
    protocols = list(object({
      protocol = string                     # tcp, udp, icmp, esp, ah, sctp, ipip, all
      ports    = optional(list(string), []) # ["80", "443", "8080-8090"]
    }))
    source_ranges           = optional(list(string))
    destination_ranges      = optional(list(string))
    source_tags             = optional(list(string))
    target_tags             = optional(list(string))
    source_service_accounts = optional(list(string))
    target_service_accounts = optional(list(string))
  }))
}
