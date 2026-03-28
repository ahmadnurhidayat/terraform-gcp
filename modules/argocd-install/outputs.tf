output "namespace" { value = var.namespace }
output "release_name" { value = helm_release.argocd.name }
output "chart_version" { value = helm_release.argocd.version }
