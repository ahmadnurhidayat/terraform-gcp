output "record_names" {
  description = "Created DNS record FQDNs"
  value       = { for k, v in google_dns_record_set.this : k => v.name }
}
