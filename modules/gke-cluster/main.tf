# GKE Cluster Module

resource "google_container_cluster" "this" {
  name     = var.cluster_name
  location = var.region
  project  = var.project_id

  network    = data.google_compute_network.this.self_link
  subnetwork = data.google_compute_subnetwork.this.self_link

  remove_default_node_pool = true
  initial_node_count       = 1

  ip_allocation_policy {
    cluster_secondary_range_name  = var.cluster_secondary_range_name
    services_secondary_range_name = var.services_secondary_range_name
  }

  network_policy {
    enabled  = var.enable_network_policy
    provider = var.enable_network_policy ? "CALICO" : "PROVIDER_UNSPECIFIED"
  }

  private_cluster_config {
    enable_private_nodes = var.enable_private_nodes
  }

  release_channel {
    channel = var.release_channel
  }
}

# Node Pools
resource "google_container_node_pool" "this" {
  for_each = { for np in var.node_pools : np.name => np }

  name       = each.value.name
  cluster    = google_container_cluster.this.name
  version    = var.cluster_version
  project    = var.project_id
  location   = var.region
  node_count = each.value.min_node

  max_pods_per_node = var.max_pods_per_node

  node_config {
    machine_type = each.value.machine_type
    preemptible  = lookup(each.value, "preemptible", false)
    spot         = lookup(each.value, "spot", false)
    disk_size_gb = lookup(each.value, "disk_size_gb", 100)
    disk_type    = lookup(each.value, "disk_type", "pd-standard")
    image_type   = lookup(each.value, "image_type", "COS_CONTAINERD")
    labels       = lookup(each.value, "labels", {})

    service_account = var.service_account_email
  }

  autoscaling {
    min_node_count = each.value.min_node
    max_node_count = each.value.max_node
  }

  management {
    auto_repair  = var.node_pool_auto_repair
    auto_upgrade = var.node_pool_auto_upgrade
  }
}

# Data sources
data "google_compute_network" "this" {
  name    = var.vpc_network
  project = var.host_project_id
}

data "google_compute_subnetwork" "this" {
  name    = var.subnet
  region  = var.region
  project = var.host_project_id
}
