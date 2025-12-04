terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "prefix" {
  default = "Abhay_Gupta"
}

variable "alert_email" {
  description = "Email to send billing alerts to"
}

provider "aws" {
  region = "us-east-1"
}

# SNS topic for billing alerts
resource "aws_sns_topic" "billing_topic" {
  name = "${var.prefix}_billing_topic"
}

resource "aws_sns_topic_subscription" "email_sub" {
  topic_arn = aws_sns_topic.billing_topic.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

# CloudWatch Billing Alarm at ₹100
resource "aws_cloudwatch_metric_alarm" "billing_alarm" {
  alarm_name          = "${var.prefix}_billing_alarm_inr_100"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "EstimatedCharges"
  namespace           = "AWS/Billing"
  period              = 21600
  statistic           = "Maximum"
  threshold           = 100
  alarm_description   = "Alarm when estimated charges exceed ₹100"
  actions_enabled     = true

  dimensions = {
    Currency = "INR"
  }

  alarm_actions = [aws_sns_topic.billing_topic.arn]
}
