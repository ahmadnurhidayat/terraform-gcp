data "google_client_config" "default" {}

data "google_container_cluster" "target" {
  name     = var.cluster_name
  location = var.region
  project  = var.project_id
}

provider "google" {
  project = var.project_id
  region  = var.region
}

provider "kubernetes" {
  host  = "https://${data.google_container_cluster.target.endpoint}"
  token = data.google_client_config.default.access_token
  cluster_ca_certificate = base64decode(
    data.google_container_cluster.target.master_auth[0].cluster_ca_certificate
  )
}

provider "helm" {
  kubernetes {
    host  = "https://${data.google_container_cluster.target.endpoint}"
    token = data.google_client_config.default.access_token
    cluster_ca_certificate = base64decode(
      data.google_container_cluster.target.master_auth[0].cluster_ca_certificate
    )
  }
}

module "argocd" {
  source = "../../../modules/argocd-install"

  namespace        = var.namespace
  create_namespace = var.create_namespace
  chart_version    = var.chart_version
  server_host      = var.server_host
  service_type     = var.service_type
  extra_values     = var.extra_values
  namespace_labels = var.namespace_labels
}
