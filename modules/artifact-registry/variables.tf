variable "project_id" {}
variable "location" {}
variable "repository_id" {}

variable "format" {
  description = "DOCKER, MAVEN, NPM, PYTHON, HELM, APT, YUM"
  default     = "DOCKER"
}

variable "description" {
  default = ""
}

variable "mode" {
  default = "STANDARD_REPOSITORY"
}

variable "cleanup_policies" {
  type = map(object({
    action     = string
    tag_state  = optional(string)
    older_than = optional(string)
  }))
  default = {}
}

variable "iam_bindings" {
  type = list(object({
    role   = string
    member = string
  }))
  default = []
}

variable "labels" {
  type    = map(string)
  default = {}
}
