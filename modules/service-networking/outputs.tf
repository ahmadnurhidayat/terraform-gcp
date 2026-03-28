output "address_name" { value = google_compute_global_address.private_ip_range.name }
output "address" { value = google_compute_global_address.private_ip_range.address }
output "peering_name" { value = google_service_networking_connection.private_connection.peering }
