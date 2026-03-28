output "instance_names" {
  description = "Names of the compute instances"
  value       = [for i in google_compute_instance.this : i.name]
}

output "instance_self_links" {
  description = "Self links of the compute instances"
  value       = [for i in google_compute_instance.this : i.self_link]
}

output "instance_group_name" {
  description = "Name of the unmanaged instance group"
  value       = google_compute_instance_group.this.name
}

output "boot_disk_names" {
  description = "Names of the boot disks"
  value       = [for d in google_compute_disk.this : d.name]
}
