# DNS Records Module
# Manages multiple DNS records in a single managed zone using for_each.

resource "google_dns_record_set" "this" {
  for_each = var.records

  project      = var.project_id
  managed_zone = var.managed_zone
  name         = "${each.key}.${var.dns_name}"
  type         = each.value.type
  ttl          = each.value.ttl
  rrdatas      = each.value.rrdatas
}
