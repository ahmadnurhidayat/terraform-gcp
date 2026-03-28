project_id  = "<project-id>"
region      = "<region>"
vpc_network = "<vpc-network>"

rules = {
  "<rule-name>-allow-ssh-iap" = {
    description   = "Allow SSH via Identity-Aware Proxy"
    direction     = "INGRESS"
    priority      = 1000
    action        = "allow"
    protocols     = [{ protocol = "tcp", ports = ["22"] }]
    source_ranges = ["35.235.240.0/20"] # IAP CIDR
    target_tags   = ["<target-tag>"]
  }

  "<rule-name>-allow-http" = {
    description   = "Allow HTTP/HTTPS from load balancer health checks"
    direction     = "INGRESS"
    priority      = 1000
    action        = "allow"
    protocols     = [{ protocol = "tcp", ports = ["80", "443"] }]
    source_ranges = ["130.211.0.0/22", "35.191.0.0/16"] # GCP LB health check ranges
    target_tags   = ["<target-tag>"]
  }

  "<rule-name>-allow-internal" = {
    description   = "Allow internal VPC traffic"
    direction     = "INGRESS"
    priority      = 1000
    action        = "allow"
    protocols     = [{ protocol = "all" }]
    source_ranges = ["<vpc-cidr>"]
  }
}
