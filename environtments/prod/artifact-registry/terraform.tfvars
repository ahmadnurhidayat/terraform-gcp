project_id    = "<project-id>"
location      = "<region>"
repository_id = "<repository-id>"

format      = "DOCKER" # DOCKER, HELM, MAVEN, NPM, PYTHON
description = "<description>"
mode        = "STANDARD_REPOSITORY"

cleanup_policies = {
  # "delete-old-untagged" = {
  #   action     = "DELETE"
  #   tag_state  = "UNTAGGED"
  #   older_than = "2592000s"  # 30 days
  # }
}

iam_bindings = [
  # { role = "roles/artifactregistry.reader", member = "serviceAccount:<sa-email>" },
  # { role = "roles/artifactregistry.writer", member = "serviceAccount:<ci-sa-email>" },
]

labels = {
  environment = "prod"
  managed-by  = "terraform"
}
