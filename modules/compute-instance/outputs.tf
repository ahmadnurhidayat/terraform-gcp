output "instance_name" {
  description = "Name of the compute instance"
  value       = google_compute_instance.this.name
}

output "instance_self_link" {
  description = "Self link of the compute instance"
  value       = google_compute_instance.this.self_link
}

output "internal_ip" {
  description = "Internal IP address"
  value       = google_compute_instance.this.network_interface[0].network_ip
}

output "external_ip" {
  description = "External IP address (null if not assigned)"
  value = (
    length(google_compute_instance.this.network_interface[0].access_config) > 0
    ? google_compute_instance.this.network_interface[0].access_config[0].nat_ip
    : null
  )
}

output "boot_disk_name" {
  description = "Name of the boot disk"
  value       = var.custom_image == null ? google_compute_disk.boot[0].name : null
}
