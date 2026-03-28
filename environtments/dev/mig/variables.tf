variable "project_id" {}
variable "region" {}
variable "zone" {}
variable "scope" {
  default = "regional" # zonal or regional
}
variable "host_project_id" {}
variable "vpc_network" {}
variable "subnet" {}
variable "mig_name" {}
variable "create_instance_template" {}
variable "template_name" {}
variable "existing_template_name" {}
variable "machine_type" {}
variable "vm_provision_model" {}
variable "image_family" {}
variable "image_project" {}
variable "disk_type" {}
variable "disk_size" {}
variable "disk_auto_delete" {}
variable "instance_count" {}
variable "autoscaler_min_replicas" {}
variable "autoscaler_max_replicas" {}
variable "autoscaler_cooldown" {}
variable "autoscaler_cpu_target" {}
