project_id         = "<project-id>"
region             = "<region>"
instance_name      = "<instance-name>"
display_name       = "<display-name>"
authorized_network = "projects/<project-id>/global/networks/<vpc-network>"

tier              = "BASIC" # BASIC or STANDARD_HA
memory_size_gb    = 1
redis_version     = "REDIS_7_0"
connect_mode      = "PRIVATE_SERVICE_ACCESS"
reserved_ip_range = null

auth_enabled            = true
transit_encryption_mode = "DISABLED"

maintenance_day  = null
maintenance_hour = 20

labels = {
  environment = "dev"
  managed-by  = "terraform"
}
