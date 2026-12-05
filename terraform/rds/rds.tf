data "aws_kms_key" "rds" {
  key_id = "alias/aws/rds"
}

resource "aws_db_subnet_group" "postgres" {
  name        = "aws-rds-private-subnet-group"
  description = "Private subnets for enterprise PostgreSQL"

  subnet_ids = [
    aws_subnet.rds_private_a.id,
    aws_subnet.rds_private_b.id
  ]

  tags = {
    Name        = "aws-rds-private-subnet-group"
    Environment = "lab"
    Project     = "enterprise-rds"
  }
}

resource "aws_db_instance" "postgres" {
  identifier = "enterprise-postgres-lab"

  engine         = "postgres"
  engine_version = "16.16"

  instance_class        = "db.t4g.micro"
  allocated_storage     = 20
  max_allocated_storage = 30
  storage_type          = "gp3"
  storage_encrypted     = true
  kms_key_id            = data.aws_kms_key.rds.arn

  db_name  = "enterprise"
  username = "dbadmin"

  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.postgres.name
  vpc_security_group_ids = [aws_security_group.rds_postgres.id]
  publicly_accessible    = false

  backup_retention_period   = 7
  deletion_protection       = true
  skip_final_snapshot       = false
  final_snapshot_identifier = "enterprise-postgres-final"

  multi_az = false

  auto_minor_version_upgrade = true

  tags = {
    Name        = "enterprise-postgres-lab"
    Environment = "lab"
    Project     = "enterprise-rds"
  }
}