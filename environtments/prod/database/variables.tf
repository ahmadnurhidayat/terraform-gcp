variable "project_id" {}
variable "region" {}
variable "zone" {}
variable "vpc_self_link" {}
variable "instance_name" {}
variable "database_version" {}
variable "database_type" {}
variable "tier" {}
variable "user_name" {}
variable "database_flags" {}
variable "additional_users" {}
variable "root_password" { sensitive = true }
variable "user_password" { sensitive = true }
