provider "google" {
  project = var.project_id
  region  = var.region
}

module "cloud_armor" {
  source = "../../../modules/cloud-armor"

  project_id     = var.project_id
  policy_name    = var.policy_name
  description    = var.description
  policy_type    = var.policy_type
  default_action = var.default_action
  rules          = var.rules
}
