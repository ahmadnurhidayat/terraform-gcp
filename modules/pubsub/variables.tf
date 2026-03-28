variable "project_id" {}

variable "topics" {
  type = map(object({
    message_retention_duration = optional(string, "86600s")
    allowed_regions            = optional(list(string))
  }))
  default = {}
}

variable "subscriptions" {
  type = map(object({
    topic                      = string
    ack_deadline_seconds       = optional(number, 20)
    message_retention_duration = optional(string, "604800s")
    retain_acked_messages      = optional(bool, false)
    expiration_ttl             = optional(string, "")
    push_endpoint              = optional(string)
  }))
  default = {}
}

variable "labels" {
  type    = map(string)
  default = {}
}
