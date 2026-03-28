resource "google_pubsub_topic" "topic" {
  for_each = var.topics

  project                    = var.project_id
  name                       = each.key
  message_retention_duration = each.value.message_retention_duration

  dynamic "message_storage_policy" {
    for_each = each.value.allowed_regions != null ? [1] : []
    content {
      allowed_persistence_regions = each.value.allowed_regions
    }
  }

  labels = var.labels
}

resource "google_pubsub_subscription" "subscription" {
  for_each = var.subscriptions

  project                    = var.project_id
  name                       = each.key
  topic                      = google_pubsub_topic.topic[each.value.topic].id
  ack_deadline_seconds       = each.value.ack_deadline_seconds
  message_retention_duration = each.value.message_retention_duration
  retain_acked_messages      = each.value.retain_acked_messages

  expiration_policy {
    ttl = each.value.expiration_ttl
  }

  dynamic "push_config" {
    for_each = each.value.push_endpoint != null ? [1] : []
    content {
      push_endpoint = each.value.push_endpoint
    }
  }
}
