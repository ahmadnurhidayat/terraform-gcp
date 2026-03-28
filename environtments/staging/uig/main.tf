provider "google" {
  project = var.project_id
  region  = var.region
}

module "uig" {
  source = "../../../modules/unmanaged-instance-group"

  project_id      = var.project_id
  region          = var.region
  zone            = var.zone
  host_project_id = var.host_project_id
  vpc_network     = var.vpc_network
  subnet          = var.subnet

  group_name     = var.group_name
  instance_names = var.instance_names
  machine_type   = var.machine_type

  vm_provision_model = var.vm_provision_model
  image_family       = var.image_family
  image_project      = var.image_project
  disk_type          = var.disk_type
  disk_size          = var.disk_size

  enable_snapshot_on_destroy = var.enable_snapshot_on_destroy
  external_ip                = false
  network_tags               = []
  labels                     = { environment = "dev" }
}
