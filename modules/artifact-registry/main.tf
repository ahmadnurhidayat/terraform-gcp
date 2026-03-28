resource "google_artifact_registry_repository" "repo" {
  project       = var.project_id
  location      = var.location
  repository_id = var.repository_id
  format        = var.format
  description   = var.description
  mode          = var.mode

  dynamic "cleanup_policies" {
    for_each = var.cleanup_policies
    content {
      id     = cleanup_policies.key
      action = cleanup_policies.value.action

      dynamic "condition" {
        for_each = cleanup_policies.value.tag_state != null ? [1] : []
        content {
          tag_state  = cleanup_policies.value.tag_state
          older_than = cleanup_policies.value.older_than
        }
      }
    }
  }

  labels = var.labels
}

resource "google_artifact_registry_repository_iam_member" "bindings" {
  for_each = {
    for b in var.iam_bindings : "${b.role}--${b.member}" => b
  }

  project    = var.project_id
  location   = var.location
  repository = google_artifact_registry_repository.repo.name
  role       = each.value.role
  member     = each.value.member
}
