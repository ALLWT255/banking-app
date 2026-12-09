variable "alb_arn_suffix" {
  description = "ARN suffix of the Application Load Balancer"
  type        = string
}
variable "target_group_arn_suffix" {
  description = "ARN suffix of the ALB target group"
  type        = string
}
variable "alert_email" {
  description = "Email address for banking infrastructure alerts"
  type        = string
  sensitive   = true
}