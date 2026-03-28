provider "google" {
  project = var.project_id
  region  = var.region
}

module "cloud_run" {
  source = "../../../modules/cloud-run"

  project_id            = var.project_id
  region                = var.region
  service_name          = var.service_name
  image                 = var.image
  service_account_email = var.service_account_email

  ingress        = var.ingress
  min_instances  = var.min_instances
  max_instances  = var.max_instances
  cpu            = var.cpu
  memory         = var.memory
  container_port = var.container_port

  env_vars        = var.env_vars
  secret_env_vars = var.secret_env_vars

  vpc_connector   = var.vpc_connector
  vpc_egress      = var.vpc_egress
  invoker_members = var.invoker_members
}
