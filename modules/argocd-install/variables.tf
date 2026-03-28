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
  description = "Extra Helm values as a raw YAML string"
  default     = ""
}

variable "namespace_labels" {
  type    = map(string)
  default = {}
}
