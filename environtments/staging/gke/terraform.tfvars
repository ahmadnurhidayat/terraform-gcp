project_id      = "<project-id>"
region          = "<region>"
host_project_id = "<host-project-id>"
vpc_network     = "<vpc-network>"
subnet          = "<subnet>"

cluster_name                  = "<cluster-name>"
cluster_version               = "<gke-version>" # e.g. 1.30.0-gke.1000
cluster_secondary_range_name  = "<pods-range-name>"
services_secondary_range_name = "<services-range-name>"
service_account_email         = "<service-account-email>"

node_pools = [
  {
    name         = "<pool-name>"
    machine_type = "<machine-type>" # e.g. e2-standard-2
    min_node     = 1
    max_node     = 3
    spot         = true
    disk_size_gb = 100
    disk_type    = "pd-standard"
    image_type   = "COS_CONTAINERD"
  }
]
