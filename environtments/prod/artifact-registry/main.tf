provider "google" {
  project = var.project_id
  region  = var.location
}

module "registry" {
  source = "../../../modules/artifact-registry"

  project_id    = var.project_id
  location      = var.location
  repository_id = var.repository_id

  format      = var.format
  description = var.description
  mode        = var.mode

  cleanup_policies = var.cleanup_policies
  iam_bindings     = var.iam_bindings
  labels           = var.labels
}
