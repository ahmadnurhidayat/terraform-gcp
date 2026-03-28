variable "project_id" {}
variable "location" {}
variable "repository_id" {}
variable "format" {}
variable "description" {}
variable "mode" {}

variable "cleanup_policies" {
  type    = map(any)
  default = {}
}

variable "iam_bindings" {
  type    = list(any)
  default = []
}

variable "labels" {
  type    = map(string)
  default = {}
}
