provider "google" {
  project = var.project_id
  region  = var.region
}

module "iam" {
  source = "../../../modules/iam"

  project_id           = var.project_id
  service_accounts     = var.service_accounts
  project_iam_bindings = var.project_iam_bindings

  # Optional: GKE workload identity
  workload_identity_bindings = var.workload_identity_bindings
}
