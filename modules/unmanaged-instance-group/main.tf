# Unmanaged Instance Group Module

resource "google_compute_instance" "this" {
  count        = length(var.instance_names)
  name         = var.instance_names[count.index]
  machine_type = var.machine_type
  project      = var.project_id
  zone         = var.zone

  tags   = var.network_tags
  labels = var.labels

  boot_disk {
    source      = google_compute_disk.this[count.index].self_link
    auto_delete = true
  }

  network_interface {
    network    = data.google_compute_network.this.self_link
    subnetwork = data.google_compute_subnetwork.this.self_link

    dynamic "access_config" {
      for_each = var.external_ip ? [1] : []
      content {}
    }
  }

  scheduling {
    provisioning_model = var.vm_provision_model
    preemptible        = var.vm_provision_model == "SPOT"
    automatic_restart  = var.vm_provision_model != "SPOT"
  }

  metadata_startup_script = var.metadata_startup_script

  depends_on = [google_compute_disk.this]
}

resource "google_compute_instance_group" "this" {
  name    = var.group_name
  project = var.project_id
  zone    = var.zone

  instances = [for instance in google_compute_instance.this : instance.self_link]
}

# Boot disks
resource "google_compute_disk" "this" {
  count   = length(var.instance_names)
  name    = "${var.instance_names[count.index]}-boot-disk"
  project = var.project_id
  zone    = var.zone
  type    = var.disk_type
  size    = var.disk_size
  image   = data.google_compute_image.this.self_link
}

# Snapshot before destroy
resource "null_resource" "snapshot_on_destroy" {
  count = var.enable_snapshot_on_destroy ? length(var.instance_names) : 0

  triggers = {
    instance_name = var.instance_names[count.index]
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

  depends_on = [google_compute_disk.this]
}

# Data sources
data "google_compute_image" "this" {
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
