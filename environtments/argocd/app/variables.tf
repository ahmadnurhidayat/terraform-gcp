variable "argocd_server" {}
variable "argocd_username" {}
variable "argocd_password" { sensitive = true }
variable "app_name" {}
variable "destination_namespace" {}
variable "repo_url" {}
variable "repo_path" {}

variable "target_revision" {
  default = "main"
}

variable "project" {
  default = "default"
}

variable "labels" {
  type    = map(string)
  default = {}
}

variable "annotations" {
  type    = map(string)
  default = {}
}
