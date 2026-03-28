terraform {
  required_version = ">= 1.3"
  required_providers {
    argocd = {
      source  = "argoproj-labs/argocd"
      version = ">= 6.0.0"
    }
  }
  backend "gcs" {
    bucket = "<tfstate-bucket>"
    prefix = "environtments/argocd/<env>/<app-name>"
  }
}
