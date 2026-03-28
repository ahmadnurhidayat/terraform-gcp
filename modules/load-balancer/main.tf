# Load Balancer Module
#
# scope = "global"   → External HTTPS LB (global IP, EXTERNAL_MANAGED)
#                      Use for: internet-facing services, CDN, multi-region
#
# scope = "regional" → Internal HTTPS LB (regional IP, INTERNAL_MANAGED)
#                      Use for: service-to-service within VPC, GKE ingress

# ── Global external LB (scope = "global") ────────────────────────────────────

resource "google_compute_global_address" "ip" {
  count        = var.scope == "global" ? 1 : 0
  project      = var.project_id
  name         = "${var.name}-ip"
  ip_version   = "IPV4"
  address_type = "EXTERNAL"
}

resource "google_compute_managed_ssl_certificate" "cert" {
  count   = var.scope == "global" && length(var.managed_ssl_domains) > 0 ? 1 : 0
  project = var.project_id
  name    = "${var.name}-cert"
  managed {
    domains = var.managed_ssl_domains
  }
}

resource "google_compute_health_check" "global" {
  count   = var.scope == "global" ? 1 : 0
  project = var.project_id
  name    = "${var.name}-hc"

  http_health_check {
    port         = var.health_check_port
    request_path = var.health_check_path
  }
}

resource "google_compute_backend_service" "global" {
  count                 = var.scope == "global" ? 1 : 0
  project               = var.project_id
  name                  = "${var.name}-backend"
  protocol              = "HTTP"
  port_name             = var.port_name
  load_balancing_scheme = "EXTERNAL_MANAGED"
  health_checks         = [google_compute_health_check.global[0].id]
  security_policy       = var.security_policy

  dynamic "backend" {
    for_each = var.backends
    content {
      group           = backend.value.group
      balancing_mode  = backend.value.balancing_mode
      capacity_scaler = backend.value.capacity_scaler
    }
  }

  log_config {
    enable      = true
    sample_rate = 1.0
  }
}

resource "google_compute_url_map" "global" {
  count           = var.scope == "global" ? 1 : 0
  project         = var.project_id
  name            = "${var.name}-url-map"
  default_service = google_compute_backend_service.global[0].id
}

resource "google_compute_target_https_proxy" "global" {
  count   = var.scope == "global" ? 1 : 0
  project = var.project_id
  name    = "${var.name}-https-proxy"
  url_map = google_compute_url_map.global[0].id
  ssl_certificates = (
    length(var.managed_ssl_domains) > 0
    ? [google_compute_managed_ssl_certificate.cert[0].id]
    : var.ssl_certificate_ids
  )
}

resource "google_compute_global_forwarding_rule" "https" {
  count                 = var.scope == "global" ? 1 : 0
  project               = var.project_id
  name                  = "${var.name}-https"
  target                = google_compute_target_https_proxy.global[0].id
  ip_address            = google_compute_global_address.ip[0].id
  port_range            = "443"
  load_balancing_scheme = "EXTERNAL_MANAGED"
}

# HTTP → HTTPS redirect (global only)
resource "google_compute_url_map" "redirect" {
  count   = var.scope == "global" ? 1 : 0
  project = var.project_id
  name    = "${var.name}-redirect"
  default_url_redirect {
    https_redirect         = true
    redirect_response_code = "MOVED_PERMANENTLY_DEFAULT"
    strip_query            = false
  }
}

resource "google_compute_target_http_proxy" "redirect" {
  count   = var.scope == "global" ? 1 : 0
  project = var.project_id
  name    = "${var.name}-http-redirect"
  url_map = google_compute_url_map.redirect[0].id
}

resource "google_compute_global_forwarding_rule" "http" {
  count                 = var.scope == "global" ? 1 : 0
  project               = var.project_id
  name                  = "${var.name}-http"
  target                = google_compute_target_http_proxy.redirect[0].id
  ip_address            = google_compute_global_address.ip[0].id
  port_range            = "80"
  load_balancing_scheme = "EXTERNAL_MANAGED"
}

# ── Regional internal LB (scope = "regional") ────────────────────────────────

resource "google_compute_address" "regional" {
  count        = var.scope == "regional" ? 1 : 0
  project      = var.project_id
  name         = "${var.name}-ip"
  region       = var.region
  address_type = "INTERNAL"
  subnetwork   = var.subnetwork
}

resource "google_compute_region_health_check" "regional" {
  count   = var.scope == "regional" ? 1 : 0
  project = var.project_id
  name    = "${var.name}-hc"
  region  = var.region

  http_health_check {
    port         = var.health_check_port
    request_path = var.health_check_path
  }
}

resource "google_compute_region_backend_service" "regional" {
  count                 = var.scope == "regional" ? 1 : 0
  project               = var.project_id
  name                  = "${var.name}-backend"
  region                = var.region
  protocol              = "HTTP"
  port_name             = var.port_name
  load_balancing_scheme = "INTERNAL_MANAGED"
  health_checks         = [google_compute_region_health_check.regional[0].id]

  dynamic "backend" {
    for_each = var.backends
    content {
      group           = backend.value.group
      balancing_mode  = backend.value.balancing_mode
      capacity_scaler = backend.value.capacity_scaler
    }
  }

  log_config {
    enable      = true
    sample_rate = 1.0
  }
}

resource "google_compute_region_url_map" "regional" {
  count           = var.scope == "regional" ? 1 : 0
  project         = var.project_id
  name            = "${var.name}-url-map"
  region          = var.region
  default_service = google_compute_region_backend_service.regional[0].id
}

resource "google_compute_region_target_http_proxy" "regional" {
  count   = var.scope == "regional" ? 1 : 0
  project = var.project_id
  name    = "${var.name}-http-proxy"
  region  = var.region
  url_map = google_compute_region_url_map.regional[0].id
}

resource "google_compute_forwarding_rule" "regional" {
  count                 = var.scope == "regional" ? 1 : 0
  project               = var.project_id
  name                  = "${var.name}-fwd"
  region                = var.region
  target                = google_compute_region_target_http_proxy.regional[0].id
  ip_address            = google_compute_address.regional[0].id
  port_range            = var.regional_port_range
  load_balancing_scheme = "INTERNAL_MANAGED"
  network               = var.network
  subnetwork            = var.subnetwork
}

# ── Unified locals ────────────────────────────────────────────────────────────

locals {
  ip_address         = var.scope == "global" ? google_compute_global_address.ip[0].address : google_compute_address.regional[0].address
  backend_service_id = var.scope == "global" ? google_compute_backend_service.global[0].id : google_compute_region_backend_service.regional[0].id
}
