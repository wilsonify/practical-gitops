resource "aws_kms_key" "sns" {
  description         = "KMS key for SNS topic ${var.name}"
  enable_key_rotation = true
}

resource "aws_sns_topic" "default" {
  name              = var.name
  kms_master_key_id = aws_kms_key.sns.arn
  tags = {
    terraform-managed = "true"
  }
}

resource "aws_sns_topic_subscription" "default" {
  topic_arn = aws_sns_topic.default.arn
  protocol  = "email"
  endpoint  = var.alert_email
}