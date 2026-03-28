variable "project_id" {}
variable "region" {}
variable "service_name" {}
variable "image" {}
variable "service_account_email" {}
variable "ingress" {}
variable "cpu" {}
variable "memory" {}
variable "vpc_egress" {}

variable "min_instances" {
  type    = number
  default = 0
}

variable "max_instances" {
  type    = number
  default = 5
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
  type    = map(any)
  default = {}
}

variable "vpc_connector" {
  default = null
}

variable "invoker_members" {
  type    = list(string)
  default = []
}
