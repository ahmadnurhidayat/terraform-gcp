project_id = "<project-id>"

secrets = {
  "<secret-name>" = {
    locations   = null # null = automatic replication; e.g. ["asia-southeast1", "asia-southeast2"]
    secret_data = null # null = manage versions outside Terraform (recommended for prod)
  }
}

iam_bindings = [
  # { secret_id = "<secret-name>", member = "serviceAccount:<sa-email>" },
]

labels = {
  environment = "prod"
  managed-by  = "terraform"
}
