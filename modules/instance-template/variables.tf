variable "project_id" {}
variable "region" {}
variable "template_name" {}
variable "machine_type" {}
variable "disk_image" {}
variable "device_name" {}
variable "vpc_network" {}
variable "host_project_id" {}
variable "subnet" {}

variable "scope" {
  description = "global = usable in any region, regional = locked to one region"
  type        = string
  default     = "regional"
  validation {
    condition     = contains(["global", "regional"], var.scope)
    error_message = "Must be global or regional."
  }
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

variable "disk_type" {
  default = "pd-ssd"
}

variable "disk_size_gb" {
  type    = number
  default = 30
}

variable "disk_auto_delete" {
  type    = bool
  default = true
}

variable "external_ip" {
  type    = bool
  default = false
}
