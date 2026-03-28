# HTTP Load Balancer (optional)

resource "google_compute_health_check" "this" {
  count   = var.enable_load_balancer ? 1 : 0
  project = var.project_id
  name    = "${var.load_balancer_name}-hc"

  check_interval_sec  = 10
  timeout_sec         = 5
  healthy_threshold   = 3
  unhealthy_threshold = 2

  http_health_check {
    request_path = "/"
    port         = var.port
  }
}

resource "google_compute_backend_service" "this" {
  count   = var.enable_load_balancer ? 1 : 0
  project = var.project_id
  name    = "${var.load_balancer_name}-backend"

  protocol    = var.lb_protocol
  port_name   = var.port_name
  timeout_sec = 10

  health_checks = [google_compute_health_check.this[0].self_link]

  backend {
    group = google_compute_instance_group_manager.this.instance_group
  }
}

resource "google_compute_url_map" "this" {
  count   = var.enable_load_balancer ? 1 : 0
  project = var.project_id
  name    = "${var.load_balancer_name}-url-map"

  default_service = google_compute_backend_service.this[0].self_link
}

resource "google_compute_target_http_proxy" "this" {
  count   = var.enable_load_balancer ? 1 : 0
  project = var.project_id
  name    = "${var.load_balancer_name}-http-proxy"

  url_map = google_compute_url_map.this[0].self_link
}

resource "google_compute_global_forwarding_rule" "this" {
  count   = var.enable_load_balancer ? 1 : 0
  project = var.project_id
  name    = "${var.load_balancer_name}-fwd-rule"

  target      = google_compute_target_http_proxy.this[0].self_link
  port_range  = var.port
  ip_protocol = "TCP"
}
