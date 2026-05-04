resource "aws_secretsmanager_secret" "db" {
  name = "wgate-db-secret"
}

resource "aws_secretsmanager_secret_version" "db_value" {
  secret_id = aws_secretsmanager_secret.db.id

  secret_string = jsonencode({
    username = "admin"
    password = "ReplaceMeSecure123!"
  })
}