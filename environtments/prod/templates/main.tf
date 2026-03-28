provider "google" {
  project = var.project_id
  region  = var.region
}

module "template" {
  source = "../../../modules/instance-template"

  project_id      = var.project_id
  region          = var.region
  scope           = var.scope
  host_project_id = var.host_project_id
  vpc_network     = var.vpc_network
  subnet          = var.subnet

  template_name      = var.template_name
  machine_type       = var.machine_type
  vm_provision_model = var.vm_provision_model
  disk_image         = var.disk_image
  disk_type          = var.disk_type
  disk_size_gb       = var.disk_size_gb
  device_name        = var.device_name
  disk_auto_delete   = var.disk_auto_delete

  external_ip  = false
  network_tags = []
  labels       = { environment = "prod" }
}
