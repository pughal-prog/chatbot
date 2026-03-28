resource "aws_cloudwatch_log_group" "chatbot_logs" {
  name              = "/chatbot/application"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "lambda_logs" {
  name              = "/aws/lambda/chatbot-lex-handler"
  retention_in_days = 7
}

# Metric alarm for high error rate
resource "aws_cloudwatch_metric_alarm" "high_error_rate" {
  alarm_name          = "chatbot-high-error-rate"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "5XXError"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Sum"
  threshold           = 10
  alarm_description   = "Triggered when 5XX errors exceed 10 in 1 minute"
  alarm_actions       = [aws_sns_topic.chatbot_alerts.arn]
}

# Metric alarm for Lambda errors
resource "aws_cloudwatch_metric_alarm" "lambda_errors" {
  alarm_name          = "chatbot-lambda-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 5
  dimensions = {
    FunctionName = "chatbot-lex-handler"
  }
  alarm_actions = [aws_sns_topic.chatbot_alerts.arn]
}

# SNS Topic for alerts
resource "aws_sns_topic" "chatbot_alerts" {
  name = "chatbot-alerts"
}

resource "aws_sns_topic_subscription" "email_alert" {
  topic_arn = aws_sns_topic.chatbot_alerts.arn
  protocol  = "email"
  endpoint  = "<your-email@example.com>"
}

# CloudWatch Dashboard
resource "aws_cloudwatch_dashboard" "chatbot_dashboard" {
  dashboard_name = "ChatbotPlatformDashboard"
  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric"
        properties = {
          title  = "Lambda Invocations"
          metrics = [["AWS/Lambda", "Invocations", "FunctionName", "chatbot-lex-handler"]]
          period = 60
          stat   = "Sum"
        }
      },
      {
        type = "metric"
        properties = {
          title  = "Lambda Errors"
          metrics = [["AWS/Lambda", "Errors", "FunctionName", "chatbot-lex-handler"]]
          period = 60
          stat   = "Sum"
        }
      },
      {
        type = "log"
        properties = {
          title   = "Application Logs"
          query   = "SOURCE '/chatbot/application' | fields @timestamp, @message | sort @timestamp desc | limit 50"
          region  = "us-east-1"
        }
      }
    ]
  })
}
