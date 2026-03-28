provider "google" {
  project = var.project_id
  region  = var.region
}

module "instance" {
  source = "../../../modules/compute-instance"

  project_id      = var.project_id
  region          = var.region
  zone            = var.zone
  host_project_id = var.host_project_id
  vpc_network     = var.vpc_network
  subnet          = var.subnet

  instance_name      = var.instance_name
  machine_type       = var.machine_type
  vm_provision_model = var.vm_provision_model

  # Option A — boot from image family (set custom_image = null)
  image_family  = var.image_family
  image_project = var.image_project

  # Option B — boot from custom image (comment out image_family/image_project above)
  # custom_image = "projects/<project>/global/images/<image-name>"

  disk_type        = var.disk_type
  disk_size        = var.disk_size
  disk_auto_delete = var.disk_auto_delete

  enable_snapshot_on_destroy = var.enable_snapshot_on_destroy
  external_ip                = var.external_ip
  network_tags               = var.network_tags
  labels                     = var.labels
}
