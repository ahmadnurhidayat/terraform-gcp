project_id = "<project-id>"

secrets = {
  "<secret-name>" = {
    locations   = null # null = automatic replication
    secret_data = null # null = manage versions outside Terraform (recommended for prod)
  }
}

iam_bindings = [
  # { secret_id = "<secret-name>", member = "serviceAccount:<sa-email>" },
]

labels = {
  environment = "staging"
  managed-by  = "terraform"
}
