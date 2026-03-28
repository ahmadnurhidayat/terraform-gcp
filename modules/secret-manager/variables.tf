variable "project_id" {}

variable "secrets" {
  type = map(object({
    locations   = optional(list(string)) # null = automatic replication
    secret_data = optional(string)       # null = manage versions outside Terraform
  }))
}

variable "iam_bindings" {
  type = list(object({
    secret_id = string
    member    = string
  }))
  default = []
}

variable "labels" {
  type    = map(string)
  default = {}
}
