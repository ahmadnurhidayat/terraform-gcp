variable "project_id" {}
variable "region" {}
variable "zone" {}
variable "group_name" {}
variable "machine_type" {}

# Network
variable "vpc_network" {}
variable "host_project_id" {}
variable "subnet" {}

variable "instance_names" {
  type = list(string)
}

variable "network_tags" {
  type    = list(string)
  default = []
}

variable "labels" {
  type    = map(string)
  default = {}
}

variable "vm_provision_model" {
  description = "STANDARD or SPOT"
  type        = string
  default     = "STANDARD"
  validation {
    condition     = contains(["STANDARD", "SPOT"], var.vm_provision_model)
    error_message = "Must be STANDARD or SPOT."
  }
}

variable "metadata_startup_script" {
  default = ""
}

# Disk
variable "image_family" {
  default = "ubuntu-2204-lts"
}

variable "image_project" {
  default = "ubuntu-os-cloud"
}

variable "disk_type" {
  default = "pd-ssd"
}

variable "disk_size" {
  type    = number
  default = 30
}

variable "enable_snapshot_on_destroy" {
  type    = bool
  default = false
}

variable "external_ip" {
  type    = bool
  default = false
}
