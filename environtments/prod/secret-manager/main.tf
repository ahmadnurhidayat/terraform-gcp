provider "google" {
  project = var.project_id
}

module "secrets" {
  source = "../../../modules/secret-manager"

  project_id   = var.project_id
  secrets      = var.secrets
  iam_bindings = var.iam_bindings
  labels       = var.labels
}
