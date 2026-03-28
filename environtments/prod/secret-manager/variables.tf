variable "project_id" {}

variable "secrets" {
  type = map(any)
}

variable "iam_bindings" {
  type    = list(any)
  default = []
}

variable "labels" {
  type    = map(string)
  default = {}
}
