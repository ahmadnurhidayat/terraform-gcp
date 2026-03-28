variable "app_name" {}
variable "repo_url" {}
variable "repo_path" {}
variable "destination_namespace" {}

variable "argocd_namespace" {
  default = "argocd"
}

variable "project" {
  default = "default"
}

variable "target_revision" {
  default = "main"
}

variable "destination_server" {
  default = "https://kubernetes.default.svc"
}

variable "labels" {
  type    = map(string)
  default = {}
}

variable "annotations" {
  type    = map(string)
  default = {}
}

variable "auto_prune" {
  type    = bool
  default = true
}

variable "auto_self_heal" {
  type    = bool
  default = true
}
