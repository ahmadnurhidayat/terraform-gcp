variable "project_id" {}
variable "region" {}
variable "service_name" {}
variable "image" {}

variable "service_account_email" {
  default = null
}

variable "ingress" {
  description = "INGRESS_TRAFFIC_ALL, INGRESS_TRAFFIC_INTERNAL_ONLY, INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER"
  default     = "INGRESS_TRAFFIC_ALL"
}

variable "min_instances" {
  type    = number
  default = 0
}

variable "max_instances" {
  type    = number
  default = 10
}

variable "cpu" {
  default = "1000m"
}

variable "memory" {
  default = "512Mi"
}

variable "container_port" {
  type    = number
  default = 8080
}

variable "env_vars" {
  type    = map(string)
  default = {}
}

variable "secret_env_vars" {
  type = map(object({
    secret  = string
    version = optional(string, "latest")
  }))
  default = {}
}

variable "vpc_connector" {
  default = null
}

variable "vpc_egress" {
  default = "ALL_TRAFFIC"
}

variable "invoker_members" {
  type    = list(string)
  default = []
}
