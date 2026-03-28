resource "google_compute_firewall" "rules" {
  for_each = var.rules

  project     = var.project_id
  network     = var.vpc_network
  name        = each.key
  description = each.value.description
  direction   = each.value.direction
  priority    = each.value.priority

  source_ranges           = each.value.direction == "INGRESS" ? each.value.source_ranges : null
  destination_ranges      = each.value.direction == "EGRESS" ? each.value.destination_ranges : null
  source_tags             = each.value.source_tags
  target_tags             = each.value.target_tags
  source_service_accounts = each.value.source_service_accounts
  target_service_accounts = each.value.target_service_accounts

  dynamic "allow" {
    for_each = each.value.action == "allow" ? each.value.protocols : []
    content {
      protocol = allow.value.protocol
      ports    = allow.value.ports
    }
  }

  dynamic "deny" {
    for_each = each.value.action == "deny" ? each.value.protocols : []
    content {
      protocol = deny.value.protocol
      ports    = deny.value.ports
    }
  }
}
