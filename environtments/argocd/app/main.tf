provider "argocd" {
  server_addr = var.argocd_server
  username    = var.argocd_username
  password    = var.argocd_password
  insecure    = true
}

module "app" {
  source = "../../modules/argocd-application"

  app_name              = var.app_name
  destination_namespace = var.destination_namespace
  repo_url              = var.repo_url
  repo_path             = var.repo_path
  target_revision       = var.target_revision
  project               = var.project

  labels      = var.labels
  annotations = var.annotations
}
