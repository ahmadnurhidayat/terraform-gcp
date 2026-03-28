resource "google_compute_network" "vpc" {
  project                 = var.project_id
  name                    = var.vpc_name
  auto_create_subnetworks = false
  routing_mode            = var.routing_mode
  mtu                     = var.mtu
}

resource "google_compute_subnetwork" "subnet" {
  for_each = var.subnets

  project                  = var.project_id
  region                   = each.value.region
  name                     = each.key
  network                  = google_compute_network.vpc.self_link
  ip_cidr_range            = each.value.cidr
  private_ip_google_access = each.value.private_google_access

  dynamic "secondary_ip_range" {
    for_each = each.value.secondary_ranges
    content {
      range_name    = secondary_ip_range.value.range_name
      ip_cidr_range = secondary_ip_range.value.cidr
    }
  }
}

resource "google_compute_shared_vpc_host_project" "host" {
  count   = var.enable_shared_vpc_host ? 1 : 0
  project = var.project_id
}

resource "google_compute_shared_vpc_service_project" "service" {
  for_each        = var.enable_shared_vpc_host ? toset(var.shared_vpc_service_projects) : toset([])
  host_project    = var.project_id
  service_project = each.value

  depends_on = [google_compute_shared_vpc_host_project.host]
}
