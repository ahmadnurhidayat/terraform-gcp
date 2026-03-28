project_id = "<project-id>"
region     = "<region>"

# global = external HTTPS LB (default), regional = internal HTTPS LB
scope = "global"

name = "<lb-name>"

# Regional LB only — set when scope = "regional"
# network    = "<vpc-network>"
# subnetwork = "<subnet>"
# regional_port_range = "443"

# Option A: Google-managed SSL cert (automatic provisioning)
managed_ssl_domains = ["<domain.example.com>"]

# Option B: bring your own cert (comment out managed_ssl_domains above)
# ssl_certificate_ids = ["<projects/.../sslCertificates/...>"]

health_check_port = 80
health_check_path = "/healthz"
port_name         = "http"

# Attach a Cloud Armor policy (optional)
security_policy = null
# security_policy = "<projects/<project-id>/global/securityPolicies/<policy-name>>"

backends = [
  {
    group           = "<projects/<project-id>/regions/<region>/instanceGroups/<mig-name>>"
    balancing_mode  = "UTILIZATION"
    capacity_scaler = 1.0
  }
]
