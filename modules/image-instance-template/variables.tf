variable "project_id" {}
variable "region" {}

variable "scope" {
  description = "global = usable in any region, regional = locked to one region"
  type        = string
  default     = "regional"
  validation {
    condition     = contains(["global", "regional"], var.scope)
    error_message = "Must be global or regional."
  }
}

# ── Image source (choose one) ─────────────────────────────────────────────────
variable "source_disk_name" {
  description = "Existing disk to build image from. null = use existing_image_name."
  default     = null
}

variable "source_disk_zone" {
  default = null
}

variable "image_name" {
  description = "Name for the new image. Required when source_disk_name is set."
  default     = null
}

variable "image_description" {
  default = null
}

variable "existing_image_name" {
  description = "Name of an existing image. Used when source_disk_name is null."
  default     = null
}

# ── Instance template ─────────────────────────────────────────────────────────
variable "template_name" {}
variable "machine_type" {}
variable "host_project_id" {}
variable "vpc_network" {}
variable "subnet" {}

variable "service_account_email" {
  default = null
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

variable "disk_type" {
  default = "pd-ssd"
}

variable "disk_size_gb" {
  type    = number
  default = 50
}

variable "disk_auto_delete" {
  type    = bool
  default = true
}

variable "external_ip" {
  type    = bool
  default = false
}

variable "network_tags" {
  type    = list(string)
  default = []
}

variable "metadata_startup_script" {
  default = ""
}

variable "labels" {
  type    = map(string)
  default = {}
}
