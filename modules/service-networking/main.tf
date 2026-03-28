resource "google_compute_global_address" "private_ip_range" {
  project       = var.project_id
  name          = var.address_name
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = var.prefix_length
  network       = var.vpc_self_link
}

resource "google_service_networking_connection" "private_connection" {
  network                 = var.vpc_self_link
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.private_ip_range.name]
}
