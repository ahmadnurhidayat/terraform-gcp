# Instance Template Module
#
# scope = "global"   → google_compute_instance_template          (usable in any region)
# scope = "regional" → google_compute_region_instance_template   (locked to one region)

data "google_compute_network" "this" {
  name    = var.vpc_network
  project = var.host_project_id
}

data "google_compute_subnetwork" "this" {
  name    = var.subnet
  region  = var.region
  project = var.host_project_id
}

# ── Global instance template (scope = "global") ───────────────────────────────

resource "google_compute_instance_template" "global" {
  count        = var.scope == "global" ? 1 : 0
  name         = var.template_name
  project      = var.project_id
  machine_type = var.machine_type
  tags         = var.network_tags
  labels       = var.labels

  disk {
    source_image = var.disk_image
    disk_type    = var.disk_type
    disk_size_gb = var.disk_size_gb
    device_name  = var.device_name
    auto_delete  = var.disk_auto_delete
    boot         = true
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

  shielded_instance_config {
    enable_secure_boot          = false
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }

  metadata_startup_script = var.metadata_startup_script

  lifecycle {
    create_before_destroy = true
  }
}

# ── Regional instance template (scope = "regional") ───────────────────────────

resource "google_compute_region_instance_template" "regional" {
  count        = var.scope == "regional" ? 1 : 0
  name         = var.template_name
  project      = var.project_id
  region       = var.region
  machine_type = var.machine_type
  tags         = var.network_tags
  labels       = var.labels

  disk {
    source_image = var.disk_image
    disk_type    = var.disk_type
    disk_size_gb = var.disk_size_gb
    device_name  = var.device_name
    auto_delete  = var.disk_auto_delete
    boot         = true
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

  shielded_instance_config {
    enable_secure_boot          = false
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }

  metadata_startup_script = var.metadata_startup_script

  lifecycle {
    create_before_destroy = true
  }
}

# ── Unified locals ────────────────────────────────────────────────────────────

locals {
  template_name      = var.scope == "global" ? google_compute_instance_template.global[0].name : google_compute_region_instance_template.regional[0].name
  template_self_link = var.scope == "global" ? google_compute_instance_template.global[0].self_link : google_compute_region_instance_template.regional[0].self_link
}
