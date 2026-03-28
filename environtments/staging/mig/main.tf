provider "google" {
  project = var.project_id
  region  = var.region
}

module "mig" {
  source = "../../../modules/managed-instance-group"

  project_id      = var.project_id
  host_project_id = var.host_project_id
  region          = var.region
  zone            = var.zone
  scope           = var.scope
  vpc_network     = var.vpc_network
  subnet          = var.subnet

  mig_name = var.mig_name

  # Set true to create a new template, false to reuse an existing one
  create_instance_template = var.create_instance_template
  template_name            = var.template_name          # used when create = true
  existing_template_name   = var.existing_template_name # used when create = false

  machine_type       = var.machine_type
  vm_provision_model = var.vm_provision_model
  image_family       = var.image_family
  image_project      = var.image_project
  disk_type          = var.disk_type
  disk_size          = var.disk_size
  disk_auto_delete   = var.disk_auto_delete

  instance_count          = var.instance_count
  autoscaler_min_replicas = var.autoscaler_min_replicas
  autoscaler_max_replicas = var.autoscaler_max_replicas
  autoscaler_cooldown     = var.autoscaler_cooldown
  autoscaler_cpu_target   = var.autoscaler_cpu_target

  port_name = "http"
  port      = 80

  enable_load_balancer       = false
  enable_snapshot_on_destroy = false
  external_ip                = false
  network_tags               = []
  labels                     = { environment = "dev" }
}
