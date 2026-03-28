project_id  = "<project-id>"
region      = "<region>"
policy_name = "<policy-name>"
description = "<policy-description>"
policy_type = "CLOUD_ARMOR" # CLOUD_ARMOR or CLOUD_ARMOR_EDGE

# default_action applies to all traffic not matched by a rule above
default_action = "allow"

rules = [
  # Block specific IP ranges
  {
    priority      = 100
    action        = "deny(403)"
    description   = "Block malicious IPs"
    src_ip_ranges = ["<ip-range-1>", "<ip-range-2>"]
  },

  # Allow specific trusted IPs (e.g. office, VPN)
  {
    priority      = 200
    action        = "allow"
    description   = "Allow trusted office IPs"
    src_ip_ranges = ["<office-ip>/32"]
  },

  # Geo-blocking via CEL expression
  {
    priority    = 300
    action      = "deny(403)"
    description = "Block traffic from specific country"
    expression  = "origin.region_code == '<COUNTRY-CODE>'"
  },

  # WAF: block SQLi attacks
  {
    priority    = 400
    action      = "deny(403)"
    description = "Block SQL injection"
    expression  = "evaluatePreconfiguredWaf('sqli-v33-stable')"
  },

  # WAF: block XSS attacks
  {
    priority    = 401
    action      = "deny(403)"
    description = "Block cross-site scripting"
    expression  = "evaluatePreconfiguredWaf('xss-v33-stable')"
  },

  # Rate limiting per IP
  {
    priority    = 500
    action      = "throttle"
    description = "Rate limit per IP: 100 req/min"
    expression  = "true"
    rate_limit = {
      count        = 100
      interval_sec = 60
    }
  },
]
