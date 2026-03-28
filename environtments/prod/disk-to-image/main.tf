provider "google" {
  project = var.project_id
  region  = var.region
}

module "image" {
  source = "../../../modules/disk-to-image"

  project_id       = var.project_id
  region           = var.region
  zone             = var.zone
  source_disk_name = var.source_disk_name
  image_name       = var.image_name
}
