provider "google" {
  project = var.project_id
}

module "pubsub" {
  source = "../../../modules/pubsub"

  project_id    = var.project_id
  topics        = var.topics
  subscriptions = var.subscriptions
  labels        = var.labels
}
