variable "project_id" {}
variable "policy_name" {}

variable "description" {
  default = ""
}

variable "policy_type" {
  description = "CLOUD_ARMOR (backend) or CLOUD_ARMOR_EDGE (CDN/external LB)"
  default     = "CLOUD_ARMOR"
}

variable "default_action" {
  description = "Default rule action: allow or deny(403)"
  default     = "allow"
}

variable "rules" {
  type = list(object({
    priority    = number
    action      = string # allow, deny(403), throttle, rate_based_ban
    description = optional(string, "")
    # IP-based: set src_ip_ranges (mutually exclusive with expression)
    src_ip_ranges = optional(list(string))
    # CEL expression: WAF rules, geo blocking, header matching, etc.
    # e.g. "evaluatePreconfiguredWaf('sqli-v33-stable')"
    # e.g. "origin.region_code == 'CN'"
    expression = optional(string)
    # Rate limiting: used with action = "throttle" or "rate_based_ban"
    rate_limit = optional(object({
      count        = number
      interval_sec = number
    }))
  }))
  default = []
}
