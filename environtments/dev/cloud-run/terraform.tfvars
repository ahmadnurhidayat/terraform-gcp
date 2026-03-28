project_id = "<project-id>"
region     = "<region>"

service_name          = "<service-name>"
image                 = "<region>-docker.pkg.dev/<project-id>/<repository>/<image>:<tag>"
service_account_email = "<sa-email>"

ingress        = "INGRESS_TRAFFIC_ALL"
min_instances  = 0
max_instances  = 5
cpu            = "1000m"
memory         = "512Mi"
container_port = 8080

env_vars = {
  # ENV_KEY = "value"
}

secret_env_vars = {
  # DB_PASSWORD = { secret = "<secret-name>", version = "latest" }
}

vpc_connector = null
vpc_egress    = "ALL_TRAFFIC"

# Allow public access (unauthenticated)
invoker_members = ["allUsers"]
# invoker_members = ["serviceAccount:<sa-email>"]
