project_id = "<project-id>"
location   = "<region>" # e.g. asia-southeast2 or ASIA

bucket_name   = "<bucket-name>"
storage_class = "STANDARD" # STANDARD, NEARLINE, COLDLINE, ARCHIVE
force_destroy = false

uniform_bucket_level_access = true
versioning_enabled          = false
public_access_prevention    = "enforced"

lifecycle_rules = [
  # {
  #   action    = "Delete"
  #   age       = 90
  # },
  # {
  #   action        = "SetStorageClass"
  #   storage_class = "NEARLINE"
  #   age           = 30
  # },
]

cors_rules = []

iam_bindings = [
  # { role = "roles/storage.objectViewer",  member = "serviceAccount:<sa-email>" },
  # { role = "roles/storage.objectCreator", member = "serviceAccount:<sa-email>" },
]

labels = {
  environment = "staging"
  managed-by  = "terraform"
}
