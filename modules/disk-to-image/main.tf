# Disk to Image Module

data "google_compute_disk" "source" {
  project = var.project_id
  name    = var.source_disk_name
  zone    = var.zone
}

resource "google_compute_image" "this" {
  project           = var.project_id
  name              = var.image_name
  source_disk       = data.google_compute_disk.source.self_link
  description       = "Custom image from disk: ${var.source_disk_name}"
  storage_locations = [var.region]

  lifecycle {
    prevent_destroy = false
  }
}
