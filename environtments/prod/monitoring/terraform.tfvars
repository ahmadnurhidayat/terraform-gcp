project_id = "<project-id>"

notification_channels = {
  "<channel-name>" = {
    display_name = "<display-name>"
    type         = "email" # email, slack, pagerduty, webhook_tokenauth
    labels = {
      email_address = "<alert@example.com>"
      # For slack: channel_name = "#alerts", auth_token = "<slack-auth-token>"
    }
  }
}

alert_policies = {
  "<policy-name>" = {
    display_name          = "<display-name>"
    combiner              = "OR"
    notification_channels = ["<channel-name>"]
    conditions = [
      {
        display_name       = "CPU utilization high"
        filter             = "resource.type=\"gce_instance\" AND metric.type=\"compute.googleapis.com/instance/cpu/utilization\""
        comparison         = "COMPARISON_GT"
        threshold_value    = 0.8
        duration           = "300s"
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_MEAN"
      }
    ]
  }
}

uptime_checks = {
  # "<check-name>" = {
  #   display_name = "<display-name>"
  #   host         = "<domain.example.com>"
  #   path         = "/"
  #   port         = 443
  #   use_ssl      = true
  #   validate_ssl = true
  # }
}
