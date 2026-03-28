variable "project_id" {}
variable "region" {}
variable "cluster_name" {}

variable "namespace" {
  default = "argocd"
}

variable "create_namespace" {
  type    = bool
  default = true
}

variable "chart_version" {}

variable "server_host" {
  default = ""
}

variable "service_type" {
  default = "ClusterIP"
}

variable "extra_values" {
  default = ""
}

variable "namespace_labels" {
  type    = map(string)
  default = {}
}
