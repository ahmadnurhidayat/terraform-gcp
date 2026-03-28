provider "google" {
  project = var.project_id
  region  = var.region
}

module "image_template" {
  source = "../../../modules/image-instance-template"

  project_id = var.project_id
  region     = var.region
  scope      = var.scope

  # ── Image source: choose Option A or Option B ──────────────────────────────
  # Option A: build image from an existing disk (comment out Option B below)
  source_disk_name  = var.source_disk_name
  source_disk_zone  = var.source_disk_zone
  image_name        = var.image_name
  image_description = var.image_description

  # Option B: use an existing image by name (comment out Option A above)
  # existing_image_name = var.existing_image_name

  # ── Instance template ──────────────────────────────────────────────────────
  template_name   = var.template_name
  machine_type    = var.machine_type
  host_project_id = var.host_project_id
  vpc_network     = var.vpc_network
  subnet          = var.subnet

  service_account_email   = var.service_account_email
  vm_provision_model      = var.vm_provision_model
  disk_type               = var.disk_type
  disk_size_gb            = var.disk_size_gb
  disk_auto_delete        = var.disk_auto_delete
  external_ip             = var.external_ip
  network_tags            = var.network_tags
  metadata_startup_script = var.metadata_startup_script
  labels                  = var.labels
}
