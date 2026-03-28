project_id   = "<project-id>"
region       = "<region>"
managed_zone = "<managed-zone-name>" # Cloud DNS managed zone name
dns_name     = "<zone.example.com.>" # must end with dot

records = {
  "<record-name>" = {
    type    = "A"
    ttl     = 300
    rrdatas = ["<ip-address>"]
  }
  # Add more records here following the same pattern
}
