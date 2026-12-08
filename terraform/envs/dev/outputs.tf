output "topic_arn" {
  value = module.messaging.topic_arn
}

output "queue_url" {
  value = module.messaging.queue_url
}

output "dlq_url" {
  value = module.messaging.dlq_url
}

output "dlq_alarm_name" {
  value = module.messaging.dlq_alarm_name
}
