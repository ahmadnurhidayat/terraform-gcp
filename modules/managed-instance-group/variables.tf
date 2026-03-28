variable "project_id" {}
variable "host_project_id" {}
variable "region" {}
variable "zone" {}
variable "mig_name" {}
variable "vpc_network" {}
variable "subnet" {}

variable "scope" {
  description = "zonal = single-zone MIG, regional = multi-zone HA MIG"
  type        = string
  default     = "regional"
  validation {
    condition     = contains(["zonal", "regional"], var.scope)
    error_message = "Must be zonal or regional."
  }
}

variable "distribution_policy_zones" {
  description = "Zones for regional MIG distribution. Empty = GCP chooses all zones in the region."
  type        = list(string)
  default     = []
}

# Instance Template
variable "create_instance_template" {
  type    = bool
  default = true
}

variable "existing_template_name" {
  default = ""
}

variable "template_name" {
  default = ""
}

variable "machine_type" {
  default = "e2-micro"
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

variable "image_family" {
  default = "ubuntu-2204-lts"
}

variable "image_project" {
  default = "ubuntu-os-cloud"
}

# Disk
variable "disk_type" {
  default = "pd-ssd"
}

variable "disk_size" {
  type    = number
  default = 30
}

variable "disk_auto_delete" {
  type    = bool
  default = true
}

variable "enable_snapshot_on_destroy" {
  type    = bool
  default = false
}

# Network
variable "external_ip" {
  type    = bool
  default = false
}

variable "network_tags" {
  type    = list(string)
  default = []
}

variable "labels" {
  type    = map(string)
  default = {}
}

# MIG & Autoscaler
variable "instance_count" {
  type    = number
  default = 1
}

variable "autoscaler_min_replicas" {
  type    = number
  default = 1
}

variable "autoscaler_max_replicas" {
  type    = number
  default = 3
}

variable "autoscaler_cooldown" {
  type    = number
  default = 60
}

variable "autoscaler_cpu_target" {
  type    = number
  default = 0.8
}

variable "port_name" {
  default = "http"
}

variable "port" {
  type    = number
  default = 80
}
