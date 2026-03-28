variable "project_id" {}
variable "region" {}
variable "policy_name" {}

variable "description" {
  default = ""
}

variable "policy_type" {
  default = "CLOUD_ARMOR"
}

variable "default_action" {
  default = "allow"
}

variable "rules" {
  type = list(object({
    priority      = number
    action        = string
    description   = optional(string, "")
    src_ip_ranges = optional(list(string))
    expression    = optional(string)
    rate_limit = optional(object({
      count        = number
      interval_sec = number
    }))
  }))
  default = []
}
