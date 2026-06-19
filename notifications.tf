# SNS Topic for alerts
resource "aws_sns_topic" "macie_findings_topic" {
  name = "macie-findings-alerts-${random_id.bucket_suffix.hex}"
}

# Email Subscription to SNS Topic
resource "aws_sns_topic_subscription" "email_subscription" {
  topic_arn = aws_sns_topic.macie_findings_topic.arn
  protocol  = "email"
  endpoint  = var.email_address
}

# SNS Topic Policy to allow EventBridge to publish findings
resource "aws_sns_topic_policy" "eventbridge_to_sns" {
  arn = aws_sns_topic.macie_findings_topic.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AllowEventBridgePublish"
        Effect    = "Allow"
        Principal = {
          Service = "events.amazonaws.com"
        }
        Action    = "sns:Publish"
        Resource  = aws_sns_topic.macie_findings_topic.arn
      }
    ]
  })
}

# EventBridge Rule to match Macie findings
resource "aws_cloudwatch_event_rule" "macie_findings_rule" {
  name        = "macie-findings-rule-${random_id.bucket_suffix.hex}"
  description = "Triggers when Amazon Macie generates a finding"

  event_pattern = jsonencode({
    source      = ["aws.macie"]
    "detail-type" = ["Macie Finding"]
  })
}

# EventBridge Target linking the Rule to the SNS Topic
resource "aws_cloudwatch_event_target" "sns_target" {
  rule      = aws_cloudwatch_event_rule.macie_findings_rule.name
  target_id = "SendToSNS"
  arn       = aws_sns_topic.macie_findings_topic.arn
}
