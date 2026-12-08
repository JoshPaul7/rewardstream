output "topic_arn" {
  description = "SNS topic the ingest-api publishes to."
  value       = aws_sns_topic.events.arn
}

output "queue_url" {
  description = "SQS queue URL the event-processor polls."
  value       = aws_sqs_queue.events.id
}

output "queue_arn" {
  description = "SQS queue ARN (for consumer IAM policies)."
  value       = aws_sqs_queue.events.arn
}

output "dlq_url" {
  description = "Dead-letter queue URL (inspect / redrive)."
  value       = aws_sqs_queue.dlq.id
}

output "dlq_alarm_name" {
  description = "CloudWatch alarm watching the DLQ."
  value       = aws_cloudwatch_metric_alarm.dlq_not_empty.alarm_name
}
