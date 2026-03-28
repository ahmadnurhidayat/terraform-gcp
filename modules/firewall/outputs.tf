output "rule_names" {
  value = { for k, v in google_compute_firewall.rules : k => v.name }
}
output "rule_self_links" {
  value = { for k, v in google_compute_firewall.rules : k => v.self_link }
}
