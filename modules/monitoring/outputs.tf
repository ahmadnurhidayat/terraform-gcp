output "notification_channel_ids" {
  value = { for k, v in google_monitoring_notification_channel.channel : k => v.id }
}
output "alert_policy_names" {
  value = { for k, v in google_monitoring_alert_policy.policy : k => v.name }
}
output "uptime_check_ids" {
  value = { for k, v in google_monitoring_uptime_check_config.uptime : k => v.uptime_check_id }
}
