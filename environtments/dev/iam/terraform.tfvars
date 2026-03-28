project_id = "<project-id>"
region     = "<region>"

service_accounts = {
  "<sa-account-id>" = {
    display_name = "<display-name>"
    description  = "<description>"
  }
}

project_iam_bindings = [
  # { member = "serviceAccount:<sa-email>", role = "roles/storage.objectViewer" },
  # { member = "serviceAccount:<sa-email>", role = "roles/cloudsql.client" },
]

# Optional: bind GKE workload identity to a Kubernetes service account
workload_identity_bindings = [
  # {
  #   service_account_id = "<sa-email>"
  #   member             = "serviceAccount:<project-id>.svc.id.goog[<namespace>/<ksa-name>]"
  # }
]
