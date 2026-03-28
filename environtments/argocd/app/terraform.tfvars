argocd_server   = "<argocd-server-host>"
argocd_username = "<argocd-username>"

# Pass via env var: export TF_VAR_argocd_password="..."
argocd_password = "<argocd-password>"

app_name              = "<app-name>"
destination_namespace = "<destination-namespace>"
repo_url              = "<https://github.com/org/repo>"
repo_path             = "<k8s/app-name>"
target_revision       = "main"
project               = "default"

labels = {
  env  = "<env>"
  team = "<team-name>"
}
