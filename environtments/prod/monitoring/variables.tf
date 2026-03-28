variable "project_id" {}

variable "notification_channels" {
  type = map(any)
}

variable "alert_policies" {
  type = map(any)
}

variable "uptime_checks" {
  type    = map(any)
  default = {}
}
