# Managed Instance Group Module
#
# scope = "zonal"    → google_compute_instance_group_manager    (single zone)
# scope = "regional" → google_compute_region_instance_group_manager (multi-zone HA)
#
# create_instance_template = true  → build a new template from image family
# create_instance_template = false → reuse an existing template by name

# ── Data sources ──────────────────────────────────────────────────────────────

data "google_compute_image" "this" {
  count   = var.create_instance_template ? 1 : 0
  family  = var.image_family
  project = var.image_project
}

data "google_compute_subnetwork" "this" {
  name    = var.subnet
  region  = var.region
  project = var.host_project_id
}

data "google_compute_instance_template" "existing" {
  count   = var.create_instance_template ? 0 : 1
  name    = var.existing_template_name
  project = var.project_id
}

# ── Instance template (optional) ──────────────────────────────────────────────

resource "google_compute_disk" "boot" {
  count   = var.create_instance_template ? 1 : 0
  name    = "${var.mig_name}-boot-disk"
  project = var.project_id
  zone    = var.zone
  type    = var.disk_type
  size    = var.disk_size
  image   = data.google_compute_image.this[0].self_link
}

resource "google_compute_instance_template" "this" {
  count        = var.create_instance_template ? 1 : 0
  name         = var.template_name
  machine_type = var.machine_type
  project      = var.project_id
  region       = var.region
  tags         = var.network_tags
  labels       = var.labels

  disk {
    source      = google_compute_disk.boot[0].self_link
    auto_delete = var.disk_auto_delete
  }

  network_interface {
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
  depends_on              = [google_compute_disk.boot]
}

locals {
  template_self_link = (
    var.create_instance_template
    ? google_compute_instance_template.this[0].self_link
    : data.google_compute_instance_template.existing[0].self_link
  )
}

# ── Zonal MIG (scope = "zonal") ───────────────────────────────────────────────

resource "google_compute_instance_group_manager" "zonal" {
  count              = var.scope == "zonal" ? 1 : 0
  name               = var.mig_name
  project            = var.project_id
  zone               = var.zone
  base_instance_name = var.mig_name
  target_size        = var.instance_count

  version {
    instance_template = local.template_self_link
    name              = "${var.mig_name}-version"
  }

  named_port {
    name = var.port_name
    port = var.port
  }
}

resource "google_compute_autoscaler" "zonal" {
  count   = var.scope == "zonal" ? 1 : 0
  name    = "${var.mig_name}-autoscaler"
  project = var.project_id
  zone    = var.zone
  target  = google_compute_instance_group_manager.zonal[0].id

  autoscaling_policy {
    max_replicas    = var.autoscaler_max_replicas
    min_replicas    = var.autoscaler_min_replicas
    cooldown_period = var.autoscaler_cooldown

    cpu_utilization {
      target = var.autoscaler_cpu_target
    }
  }
}

# ── Regional MIG (scope = "regional") ────────────────────────────────────────

resource "google_compute_region_instance_group_manager" "regional" {
  count              = var.scope == "regional" ? 1 : 0
  name               = var.mig_name
  project            = var.project_id
  region             = var.region
  base_instance_name = var.mig_name
  target_size        = var.instance_count

  version {
    instance_template = local.template_self_link
    name              = "${var.mig_name}-version"
  }

  named_port {
    name = var.port_name
    port = var.port
  }

  dynamic "distribution_policy_zones" {
    for_each = var.distribution_policy_zones
    content {
      zone = distribution_policy_zones.value
    }
  }
}

resource "google_compute_region_autoscaler" "regional" {
  count   = var.scope == "regional" ? 1 : 0
  name    = "${var.mig_name}-autoscaler"
  project = var.project_id
  region  = var.region
  target  = google_compute_region_instance_group_manager.regional[0].id

  autoscaling_policy {
    max_replicas    = var.autoscaler_max_replicas
    min_replicas    = var.autoscaler_min_replicas
    cooldown_period = var.autoscaler_cooldown

    cpu_utilization {
      target = var.autoscaler_cpu_target
    }
  }
}

# ── Unified locals (same interface regardless of scope) ───────────────────────

locals {
  mig_name       = var.scope == "zonal" ? google_compute_instance_group_manager.zonal[0].name : google_compute_region_instance_group_manager.regional[0].name
  mig_self_link  = var.scope == "zonal" ? google_compute_instance_group_manager.zonal[0].self_link : google_compute_region_instance_group_manager.regional[0].self_link
  mig_id         = var.scope == "zonal" ? google_compute_instance_group_manager.zonal[0].id : google_compute_region_instance_group_manager.regional[0].id
  instance_group = var.scope == "zonal" ? google_compute_instance_group_manager.zonal[0].instance_group : google_compute_region_instance_group_manager.regional[0].instance_group
}

# ── Snapshot on destroy ───────────────────────────────────────────────────────

resource "null_resource" "pre_destroy_snapshot" {
  count = var.enable_snapshot_on_destroy ? 1 : 0

  triggers = {
    mig_name   = var.mig_name
    scope      = var.scope
    zone       = var.zone
    region     = var.region
    project_id = var.project_id
  }

  provisioner "local-exec" {
    when    = destroy
    command = <<-EOT
      LOCATION_FLAG=$([ "${self.triggers.scope}" = "zonal" ] && echo "--zone=${self.triggers.zone}" || echo "--region=${self.triggers.region}")
      INSTANCES=$(gcloud compute instance-groups managed list-instances ${self.triggers.mig_name} \
        $LOCATION_FLAG --project=${self.triggers.project_id} --format="value(instance)")
      for NAME in $INSTANCES; do
        gcloud compute disks snapshot $NAME \
          --snapshot-names=${self.triggers.mig_name}-snap-$(date +%Y%m%d%H%M%S) \
          --zone=${self.triggers.zone} --project=${self.triggers.project_id}
      done
    EOT
  }
}
