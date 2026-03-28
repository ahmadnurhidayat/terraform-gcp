variable "project_id" {}
variable "bucket_name" {}
variable "location" {}

variable "storage_class" {
  default = "STANDARD"
}

variable "uniform_bucket_level_access" {
  type    = bool
  default = true
}

variable "force_destroy" {
  type    = bool
  default = false
}

variable "public_access_prevention" {
  default = "enforced"
}

variable "versioning_enabled" {
  type    = bool
  default = false
}

variable "lifecycle_rules" {
  type = list(object({
    action             = string
    storage_class      = optional(string)
    age                = optional(number)
    num_newer_versions = optional(number)
    with_state         = optional(string)
  }))
  default = []
}

variable "cors_rules" {
  type = list(object({
    origin          = list(string)
    method          = list(string)
    response_header = list(string)
    max_age_seconds = number
  }))
  default = []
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
