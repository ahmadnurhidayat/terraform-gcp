# Compute Instance Module
# Supports both image-family-based and custom-image-based boot disks.
# Set `custom_image` to use a specific image, or leave null to use `image_family`.

resource "google_compute_instance" "this" {
  name         = var.instance_name
  machine_type = var.machine_type
  project      = var.project_id
  zone         = var.zone

  tags   = var.network_tags
  labels = var.labels

  boot_disk {
    source      = var.custom_image == null ? google_compute_disk.boot[0].self_link : null
    auto_delete = var.disk_auto_delete

    dynamic "initialize_params" {
      for_each = var.custom_image != null ? [1] : []
      content {
        image = var.custom_image
        size  = var.disk_size
        type  = var.disk_type
      }
    }
  }

  network_interface {
    network    = data.google_compute_network.this.self_link
    subnetwork = data.google_compute_subnetwork.this.self_link

    dynamic "access_config" {
      for_each = var.external_ip ? [1] : []
      content {}
    }
  }

  service_account {
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }

  scheduling {
    provisioning_model = var.vm_provision_model
    preemptible        = var.vm_provision_model == "SPOT"
    automatic_restart  = var.vm_provision_model != "SPOT"
  }

  metadata_startup_script = var.metadata_startup_script

  depends_on = [google_compute_disk.boot]
}

# Separate boot disk — only when using image family (not custom image)
resource "google_compute_disk" "boot" {
  count = var.custom_image == null ? 1 : 0

  name    = "${var.instance_name}-boot-disk"
  project = var.project_id
  zone    = var.zone
  type    = var.disk_type
  size    = var.disk_size
  image   = data.google_compute_image.this[0].self_link
}

# Snapshot before destroy
resource "null_resource" "pre_destroy_snapshot" {
  count = var.enable_snapshot_on_destroy ? 1 : 0

  triggers = {
    instance_name = var.instance_name
    zone          = var.zone
    project_id    = var.project_id
  }

  provisioner "local-exec" {
    when    = destroy
    command = <<-EOT
      gcloud compute disks snapshot ${self.triggers.instance_name}-boot-disk \
        --snapshot-names=${self.triggers.instance_name}-snapshot-$(date +%Y%m%d%H%M%S) \
        --zone=${self.triggers.zone} \
        --project=${self.triggers.project_id}
    EOT
  }

  depends_on = [google_compute_instance.this]
}

# Data sources
data "google_compute_image" "this" {
  count   = var.custom_image == null ? 1 : 0
  family  = var.image_family
  project = var.image_project
}

data "google_compute_network" "this" {
  name    = var.vpc_network
  project = var.host_project_id
}

data "google_compute_subnetwork" "this" {
  name    = var.subnet
  region  = var.region
  project = var.host_project_id
}
