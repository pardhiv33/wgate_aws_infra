# ECS Logs
resource "aws_cloudwatch_log_group" "ecs_acs" {
  name              = "/ecs/acs"
  retention_in_days = 7
}

resource "aws_cloudwatch_log_group" "ecs_bengine" {
  name              = "/ecs/bengine"
  retention_in_days = 7
}

resource "aws_cloudwatch_log_group" "ecs_risk" {
  name              = "/ecs/risk"
  retention_in_days = 7
}

# S3 bucket for CloudTrail
resource "aws_s3_bucket" "logs" {
  bucket = "wgate-logs-${random_id.suffix.hex}"
}

resource "random_id" "suffix" {
  byte_length = 4
}

# CloudTrail
resource "aws_cloudtrail" "main" {
  name           = "wgate-trail"
  s3_bucket_name = aws_s3_bucket.logs.id
}

# GuardDuty
resource "aws_guardduty_detector" "main" {
  enable = true
}
