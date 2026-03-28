# ArgoCD Application Module

terraform {
  required_providers {
    argocd = {
      source  = "argoproj-labs/argocd"
      version = ">= 6.0.0"
    }
  }
}

resource "argocd_application" "this" {
  metadata {
    name      = var.app_name
    namespace = var.argocd_namespace

    labels = merge(
      { "managed-by" = "Terraform" },
      var.labels
    )

    annotations = var.annotations
  }

  spec {
    project = var.project

    source {
      repo_url        = var.repo_url
      path            = var.repo_path
      target_revision = var.target_revision
    }

    destination {
      server    = var.destination_server
      namespace = var.destination_namespace
    }

    sync_policy {
      automated {
        prune     = var.auto_prune
        self_heal = var.auto_self_heal
      }
    }
  }
}
