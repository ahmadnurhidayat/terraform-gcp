# Required Variables
variable "project_id" {}
variable "region" {}
variable "zone" {}
variable "instance_name" {}
variable "machine_type" {}

# Network
variable "vpc_network" {}
variable "host_project_id" {}
variable "subnet" {}
variable "external_ip" {}
variable "network_tags" {}

# Boot Disk
variable "custom_image" {}
variable "image_family" {}
variable "image_project" {}
variable "disk_type" {}
variable "disk_size" {}
variable "disk_auto_delete" {}

# Scheduling
variable "vm_provision_model" {
  description = "STANDARD or SPOT"
  type        = string
  validation {
    condition     = contains(["STANDARD", "SPOT"], var.vm_provision_model)
    error_message = "Must be STANDARD or SPOT."
  }
}

# Optional
variable "metadata_startup_script" {}
variable "labels" {}
variable "enable_snapshot_on_destroy" {}