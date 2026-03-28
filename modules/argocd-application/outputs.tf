output "app_name" {
  description = "Name of the ArgoCD application"
  value       = argocd_application.this.metadata[0].name
}
