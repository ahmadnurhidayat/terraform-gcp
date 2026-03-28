# Image → Instance Template Module
#
# Step 1 (optional): create a custom image from an existing disk
#   Set source_disk_name + source_disk_zone + image_name to trigger.
#   Or set existing_image_name to skip and use an already-baked image.
#
# Step 2: create an instance template from the resolved image
#   scope = "global"   → google_compute_instance_template
#   scope = "regional" → google_compute_region_instance_template

# ── Data sources ──────────────────────────────────────────────────────────────

data "google_compute_network" "vpc" {
  name    = var.vpc_network
  project = var.host_project_id
}

data "google_compute_subnetwork" "subnet" {
  name    = var.subnet
  region  = var.region
  project = var.host_project_id
}

# ── Step 1: resolve the image ─────────────────────────────────────────────────

data "google_compute_disk" "source" {
  count   = var.source_disk_name != null ? 1 : 0
  project = var.project_id
  name    = var.source_disk_name
  zone    = var.source_disk_zone
}

resource "google_compute_image" "from_disk" {
  count             = var.source_disk_name != null ? 1 : 0
  project           = var.project_id
  name              = var.image_name
  source_disk       = data.google_compute_disk.source[0].self_link
  description       = coalesce(var.image_description, "Custom image from disk: ${var.source_disk_name}")
  storage_locations = [var.region]
  labels            = var.labels

  lifecycle {
    create_before_destroy = true
  }
}

data "google_compute_image" "existing" {
  count   = var.source_disk_name == null ? 1 : 0
  project = var.project_id
  name    = var.existing_image_name
}

locals {
  image_self_link = (
    var.source_disk_name != null
    ? google_compute_image.from_disk[0].self_link
    : data.google_compute_image.existing[0].self_link
  )
}

# ── Step 2: global instance template (scope = "global") ───────────────────────

resource "google_compute_instance_template" "global" {
  count        = var.scope == "global" ? 1 : 0
  name         = var.template_name
  project      = var.project_id
  machine_type = var.machine_type
  tags         = var.network_tags
  labels       = var.labels

  disk {
    source_image = local.image_self_link
    disk_type    = var.disk_type
    disk_size_gb = var.disk_size_gb
    auto_delete  = var.disk_auto_delete
    boot         = true
  }

  network_interface {
    network    = data.google_compute_network.vpc.self_link
    subnetwork = data.google_compute_subnetwork.subnet.self_link

    dynamic "access_config" {
      for_each = var.external_ip ? [1] : []
      content {}
    }
  }

  service_account {
    email  = var.service_account_email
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

# ── Step 2: regional instance template (scope = "regional") ───────────────────

resource "google_compute_region_instance_template" "regional" {
  count        = var.scope == "regional" ? 1 : 0
  name         = var.template_name
  project      = var.project_id
  region       = var.region
  machine_type = var.machine_type
  tags         = var.network_tags
  labels       = var.labels

  disk {
    source_image = local.image_self_link
    disk_type    = var.disk_type
    disk_size_gb = var.disk_size_gb
    auto_delete  = var.disk_auto_delete
    boot         = true
  }

  network_interface {
    network    = data.google_compute_network.vpc.self_link
    subnetwork = data.google_compute_subnetwork.subnet.self_link

    dynamic "access_config" {
      for_each = var.external_ip ? [1] : []
      content {}
    }
  }

  service_account {
    email  = var.service_account_email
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
