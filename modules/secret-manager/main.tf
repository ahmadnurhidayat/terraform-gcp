resource "google_secret_manager_secret" "secret" {
  for_each  = var.secrets
  project   = var.project_id
  secret_id = each.key

  replication {
    dynamic "user_managed" {
      for_each = each.value.locations != null ? [1] : []
      content {
        dynamic "replicas" {
          for_each = each.value.locations
          content {
            location = replicas.value
          }
        }
      }
    }
    dynamic "auto" {
      for_each = each.value.locations == null ? [1] : []
      content {}
    }
  }

  labels = var.labels
}

resource "google_secret_manager_secret_version" "version" {
  for_each = {
    for k, v in var.secrets : k => v if v.secret_data != null
  }

  secret      = google_secret_manager_secret.secret[each.key].id
  secret_data = each.value.secret_data
}

resource "google_secret_manager_secret_iam_member" "accessor" {
  for_each = {
    for b in var.iam_bindings : "${b.secret_id}--${b.member}" => b
  }

  project   = var.project_id
  secret_id = each.value.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = each.value.member
}
