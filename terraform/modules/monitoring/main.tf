resource "aws_cloudwatch_metric_alarm" "alb_healthy_targets" {
  alarm_name        = "banking-alb-healthy-targets"
  alarm_description = "Alerts when fewer than 2 ALB targets are healthy"
  alarm_actions     = [aws_sns_topic.banking_alerts.arn]

  namespace   = "AWS/ApplicationELB"
  metric_name = "HealthyHostCount"

  statistic           = "Minimum"
  period              = 60
  evaluation_periods  = 2
  threshold           = 2
  comparison_operator = "LessThanThreshold"

  treat_missing_data = "breaching"

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
    TargetGroup  = var.target_group_arn_suffix
  }
}
resource "aws_sns_topic" "banking_alerts" {
  name = "banking-app-dev-alerts"
}
resource "aws_sns_topic_subscription" "banking_email_alerts" {
  topic_arn = aws_sns_topic.banking_alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}