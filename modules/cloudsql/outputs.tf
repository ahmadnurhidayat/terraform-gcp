output "instance_name" {
  description = "Cloud SQL instance name"
  value       = module.cloudsql.instance_name
}

output "instance_connection_name" {
  description = "Connection name for the instance"
  value       = module.cloudsql.instance_connection_name
}

output "private_ip_address" {
  description = "Private IP address"
  value       = module.cloudsql.private_ip_address
}

output "public_ip_address" {
  description = "Public IP address"
  value       = module.cloudsql.public_ip_address
}
