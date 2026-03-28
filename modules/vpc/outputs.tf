output "vpc_name" { value = google_compute_network.vpc.name }
output "vpc_self_link" { value = google_compute_network.vpc.self_link }
output "vpc_id" { value = google_compute_network.vpc.id }
output "subnet_self_links" {
  value = { for k, v in google_compute_subnetwork.subnet : k => v.self_link }
}
output "subnet_ids" {
  value = { for k, v in google_compute_subnetwork.subnet : k => v.id }
}
