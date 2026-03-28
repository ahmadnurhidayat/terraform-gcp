resource "kubernetes_namespace" "argocd" {
  count = var.create_namespace ? 1 : 0

  metadata {
    name   = var.namespace
    labels = var.namespace_labels
  }
}

resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = var.chart_version
  namespace        = var.namespace
  create_namespace = false
  wait             = true
  timeout          = 600

  depends_on = [kubernetes_namespace.argocd]

  values = var.extra_values != "" ? [var.extra_values] : []

  dynamic "set" {
    for_each = var.server_host != "" ? [1] : []
    content {
      name  = "global.domain"
      value = var.server_host
    }
  }

  set {
    name  = "server.service.type"
    value = var.service_type
  }
}
