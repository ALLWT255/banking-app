output "sns_topic_arn" {
  description = "ARN of the banking application SNS alerts topic"
  value       = aws_sns_topic.banking_alerts.arn
}