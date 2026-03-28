project_id  = "<project-id>"
region      = "<region>"
vpc_network = "<vpc-network>"

rules = {
  "<rule-name>-allow-ssh" = {
    description   = "Allow SSH from internal network"
    direction     = "INGRESS"
    priority      = 1000
    action        = "allow"
    protocols     = [{ protocol = "tcp", ports = ["22"] }]
    source_ranges = ["<10.x.x.x/xx>"]
    target_tags   = ["<target-tag>"]
  }

  "<rule-name>-allow-http" = {
    description   = "Allow HTTP/HTTPS traffic"
    direction     = "INGRESS"
    priority      = 1000
    action        = "allow"
    protocols     = [{ protocol = "tcp", ports = ["80", "443"] }]
    source_ranges = ["0.0.0.0/0"]
    target_tags   = ["<target-tag>"]
  }

  "<rule-name>-deny-all-egress" = {
    description        = "Deny all egress by default"
    direction          = "EGRESS"
    priority           = 65534
    action             = "deny"
    protocols          = [{ protocol = "all" }]
    destination_ranges = ["0.0.0.0/0"]
  }
}
