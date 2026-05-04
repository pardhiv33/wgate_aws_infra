resource "aws_db_instance" "db" {
  engine               = "mysql"
  instance_class       = "db.t4g.medium"
  allocated_storage    = 20

  db_name              = var.db_name
  username             = "admin"
  password             = "ReplaceMeSecure123!"

  multi_az             = true
  publicly_accessible  = false

  vpc_security_group_ids = [var.db_sg]

  storage_encrypted = true
  kms_key_id        = var.kms_key

  backup_retention_period = 7
}