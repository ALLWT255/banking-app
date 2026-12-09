# Outputs from this module will be defined here.
output "target_group_arn_suffix" {
  description = "Target group ARN suffix for CloudWatch monitoring"
  value       = aws_lb_target_group.backend.arn_suffix
}
output "alb_arn_suffix" {
  description = "ALB ARN suffix for CloudWatch monitoring"
  value       = aws_lb.main.arn_suffix
}