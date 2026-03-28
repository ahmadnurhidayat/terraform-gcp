resource "google_service_account" "sa" {
  for_each = var.service_accounts

  project      = var.project_id
  account_id   = each.key
  display_name = each.value.display_name
  description  = each.value.description
}

resource "google_project_iam_member" "bindings" {
  for_each = {
    for b in var.project_iam_bindings : "${b.role}--${b.member}" => b
  }

  project = var.project_id
  role    = each.value.role
  member  = each.value.member
}

resource "google_service_account_iam_member" "workload_identity" {
  for_each = {
    for wi in var.workload_identity_bindings :
    "${wi.service_account_id}--${wi.member}" => wi
  }

  service_account_id = "projects/${var.project_id}/serviceAccounts/${each.value.service_account_id}"
  role               = "roles/iam.workloadIdentityUser"
  member             = each.value.member
}
