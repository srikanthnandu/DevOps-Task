resource "aws_kms_key" "secrets_key" {
  description         = "KMS key for secrets"
  enable_key_rotation = true
}