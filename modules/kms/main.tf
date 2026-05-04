resource "aws_kms_key" "main" {
  description             = "wGate KMS Key"
  enable_key_rotation     = true
}