variable "project_id" {}
variable "region" {}
variable "scope" {
  default = "regional" # global or regional
}

# Option A
variable "source_disk_name" { default = null }
variable "source_disk_zone" { default = null }
variable "image_name" { default = null }
variable "image_description" { default = null }

# Option B
variable "existing_image_name" { default = null }

# Template
variable "template_name" {}
variable "machine_type" {}
variable "host_project_id" {}
variable "vpc_network" {}
variable "subnet" {}
variable "service_account_email" { default = null }
variable "vm_provision_model" { default = "STANDARD" }
variable "disk_type" { default = "pd-ssd" }
variable "disk_size_gb" { default = 50 }
variable "disk_auto_delete" { default = true }
variable "external_ip" { default = false }
variable "network_tags" { default = [] }
variable "metadata_startup_script" { default = "" }
variable "labels" { default = {} }
