variable "project_id" {}
variable "region" {}
variable "scope" {
  default = "regional" # global or regional
}
variable "host_project_id" {}
variable "vpc_network" {}
variable "subnet" {}
variable "template_name" {}
variable "machine_type" {}
variable "vm_provision_model" {}
variable "disk_image" {}
variable "disk_type" {}
variable "disk_size_gb" {}
variable "device_name" {}
variable "disk_auto_delete" {}
