provider "google" {
  project = var.project_id
  region  = var.region
}

module "gke" {
  source = "../../../modules/gke-cluster"

  project_id      = var.project_id
  region          = var.region
  host_project_id = var.host_project_id
  vpc_network     = var.vpc_network
  subnet          = var.subnet

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  cluster_secondary_range_name  = var.cluster_secondary_range_name
  services_secondary_range_name = var.services_secondary_range_name

  max_pods_per_node     = 110
  enable_network_policy = true
  enable_private_nodes  = true
  release_channel       = "REGULAR"

  node_pool_auto_repair  = true
  node_pool_auto_upgrade = true # enabled in prod
  service_account_email  = var.service_account_email

  node_pools = var.node_pools
}
