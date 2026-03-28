project_id   = "<project-id>"
region       = "<region>"
cluster_name = "<cluster-name>"

namespace        = "argocd"
create_namespace = true
chart_version    = "<chart-version>" # e.g. 7.8.0
server_host      = "<argocd.example.com>"
service_type     = "ClusterIP"

# Optional: extra Helm values as inline YAML
# extra_values = <<-EOT
#   server:
#     ingress:
#       enabled: true
#       ingressClassName: nginx
#       hostname: <argocd.example.com>
#   configs:
#     params:
#       server.insecure: "true"
# EOT
