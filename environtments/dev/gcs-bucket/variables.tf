variable "project_id" {}
variable "bucket_name" {}
variable "location" {}
variable "storage_class" {}
variable "public_access_prevention" {}

variable "uniform_bucket_level_access" {
  type    = bool
  default = true
}

variable "force_destroy" {
  type    = bool
  default = false
}

variable "versioning_enabled" {
  type    = bool
  default = false
}

variable "lifecycle_rules" {
  type    = list(any)
  default = []
}

variable "cors_rules" {
  type    = list(any)
  default = []
}

variable "iam_bindings" {
  type    = list(any)
  default = []
}

variable "labels" {
  type    = map(string)
  default = {}
}
