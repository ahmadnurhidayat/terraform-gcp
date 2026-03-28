provider "google" {
  project = var.project_id
  region  = var.location
}

module "bucket" {
  source = "../../../modules/gcs-bucket"

  project_id  = var.project_id
  bucket_name = var.bucket_name
  location    = var.location

  storage_class               = var.storage_class
  uniform_bucket_level_access = var.uniform_bucket_level_access
  force_destroy               = var.force_destroy
  public_access_prevention    = var.public_access_prevention
  versioning_enabled          = var.versioning_enabled

  lifecycle_rules = var.lifecycle_rules
  cors_rules      = var.cors_rules
  iam_bindings    = var.iam_bindings
  labels          = var.labels
}
