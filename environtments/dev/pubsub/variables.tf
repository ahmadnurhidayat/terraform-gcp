variable "project_id" {}

variable "topics" {
  type = map(any)
}

variable "subscriptions" {
  type = map(any)
}

variable "labels" {
  type    = map(string)
  default = {}
}
