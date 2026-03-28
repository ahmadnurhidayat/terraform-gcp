project_id = "<project-id>"

topics = {
  "<topic-name>" = {
    message_retention_duration = "86600s"
  }
}

subscriptions = {
  "<subscription-name>" = {
    topic                      = "<topic-name>"
    ack_deadline_seconds       = 20
    message_retention_duration = "604800s"
    retain_acked_messages      = false
    expiration_ttl             = ""
    # push_endpoint = "<https://example.com/push>"  # omit for pull subscription
  }
}

labels = {
  environment = "staging"
  managed-by  = "terraform"
}
