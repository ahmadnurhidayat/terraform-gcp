resource "google_monitoring_notification_channel" "channel" {
  for_each = var.notification_channels

  project      = var.project_id
  display_name = each.value.display_name
  type         = each.value.type
  labels       = each.value.labels
}

resource "google_monitoring_alert_policy" "policy" {
  for_each = var.alert_policies

  project      = var.project_id
  display_name = each.value.display_name
  combiner     = each.value.combiner
  enabled      = each.value.enabled

  dynamic "conditions" {
    for_each = each.value.conditions
    content {
      display_name = conditions.value.display_name

      condition_threshold {
        filter          = conditions.value.filter
        comparison      = conditions.value.comparison
        threshold_value = conditions.value.threshold_value
        duration        = conditions.value.duration

        aggregations {
          alignment_period   = conditions.value.alignment_period
          per_series_aligner = conditions.value.per_series_aligner
        }
      }
    }
  }

  notification_channels = [
    for ch in each.value.notification_channels :
    google_monitoring_notification_channel.channel[ch].id
  ]

  alert_strategy {
    auto_close = "604800s"
  }
}

resource "google_monitoring_uptime_check_config" "uptime" {
  for_each = var.uptime_checks

  project      = var.project_id
  display_name = each.value.display_name
  timeout      = each.value.timeout
  period       = each.value.period

  http_check {
    path         = each.value.path
    port         = each.value.port
    use_ssl      = each.value.use_ssl
    validate_ssl = each.value.validate_ssl
  }

  monitored_resource {
    type = "uptime_url"
    labels = {
      project_id = var.project_id
      host       = each.value.host
    }
  }
}
