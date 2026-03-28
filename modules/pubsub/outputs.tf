output "topic_ids" {
  value = { for k, v in google_pubsub_topic.topic : k => v.id }
}
output "subscription_ids" {
  value = { for k, v in google_pubsub_subscription.subscription : k => v.id }
}
