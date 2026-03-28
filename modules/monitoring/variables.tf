variable "project_id" {}

variable "notification_channels" {
  type = map(object({
    display_name = string
    type         = string # email, slack, pagerduty, webhook_tokenauth
    labels       = map(string)
  }))
  default = {}
}

variable "alert_policies" {
  type = map(object({
    display_name          = string
    combiner              = optional(string, "OR")
    enabled               = optional(bool, true)
    notification_channels = optional(list(string), [])
    conditions = list(object({
      display_name       = string
      filter             = string
      comparison         = string
      threshold_value    = number
      duration           = string
      alignment_period   = string
      per_series_aligner = string
    }))
  }))
  default = {}
}

variable "uptime_checks" {
  type = map(object({
    display_name = string
    host         = string
    path         = optional(string, "/")
    port         = optional(number, 443)
    use_ssl      = optional(bool, true)
    validate_ssl = optional(bool, true)
    timeout      = optional(string, "10s")
    period       = optional(string, "60s")
  }))
  default = {}
}
